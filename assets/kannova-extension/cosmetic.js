/* Kannova's conservative reversible cosmetic layer.
 * 34 exact generic selectors and their matching domain exceptions derived
 * from bundled EasyList (see assets/easylist.txt for list attribution).
 * No broad mutation observer, scripted CAPTCHA handling, text sniffing,
 * form changes, player CSS, or verification auto-accept.
 */
(() => {
    "use strict";
    const generic = ["#ad-overlay","#ad-popup","#ad-slot","#ad-wrapper","#ad_banner","#ad_container","#ad_overlay","#ad_popup_background","#ad_popup_wrapper","#ad_slot","#ad_wrapper","#ads-banner","#ads-container","#ads-slot","#ads-wrapper","#ads_banner","#ads_container","#ads_overlay","#ads_popup","#ads_wrapper",".ad-overlay",".ad-popup",".ad-popup-content",".ad-slot",".ad-wrapper",".ad_banner",".ad_container",".ad_slot",".ad_wrapper",".ads-banner",".ads-wrapper",".ads_banner",".ads_slot",".ads_wrapper"];
    const exceptions = {"#ad-wrapper":["ufoevidence.org"],"#ad_banner":["mediafire.com"],"#ads-wrapper":["finvtech.com","herstage.com","sportynew.com","travel13.com"],".ad-popup":["tapahtumat.iijokiseutu.fi","tapahtumat.kaleva.fi","tapahtumat.koillissanomat.fi","tapahtumat.lapinkansa.fi","tapahtumat.pyhajokiseutu.fi","tapahtumat.raahenseutu.fi","tapahtumat.rantalakeus.fi","tapahtumat.siikajokilaakso.fi"],".ad-wrapper":["lifeinvader.com","marginalreport.net","spanishdict.com","studentski-servis.com"],".ad_banner":["clien.net","mediafire.com"],".ad_container":["classy-online.jp","thelocal.at","thelocal.ch","thelocal.de","thelocal.dk","thelocal.es","thelocal.fr","thelocal.it","thelocal.no","thelocal.se"],".ads-banner":["in.fo","moovitapp.com"],".ads_wrapper":["search.conduit.com"]};
    // Explicit promoted-card components only. Never hide the watch page's
    // player, video controls, ad state, challenge, or ordinary video cards.
    const youtube = [
        "ytd-promoted-sparkles-web-renderer",
        "ytd-promoted-sparkles-text-search-renderer",
        "ytd-display-ad-renderer",
        "ytd-in-feed-ad-layout-renderer"
    ];
    const suffix = (host,domain) => host===domain || host.endsWith("."+domain);
    let enabled = false, style = null;
    const host = () => location.hostname.toLowerCase().replace(/\.+$/,"");
    function protectedPage(h) {
        const p=location.pathname;
        return suffix(h,"accounts.google.com")||suffix(h,"cloudflare.com")||
            suffix(h,"hcaptcha.com")||suffix(h,"recaptcha.net")||p.startsWith("/cdn-cgi/")||
            ((suffix(h,"google.com")||suffix(h,"gstatic.com"))&&p.startsWith("/recaptcha/"))||
            /just a moment|checking your browser|verify you are human|security check/i.test(document.title);
    }
    function clear() {
        if(style)style.remove();
        style=null;
    }
    function apply() {
        const h=host();
        if(!enabled||protectedPage(h)||suffix(h,"google.com")){clear();return;}
        const selected=suffix(h,"youtube.com")?youtube:generic.filter(s=>!(exceptions[s]||[]).some(d=>suffix(h,d)));
        if(!selected.length){clear();return;}
        // Prevent a generic wrapper from hiding embedded media/verification,
        // editable fields or a form if a site happens to reuse an ad-like name.
        const guard=":not(:is(video,audio,picture,canvas,iframe,form,input,textarea,button,[contenteditable])):not(:has(video,audio,canvas,form,input,textarea,[contenteditable],iframe[src*='captcha'],iframe[src*='turnstile']))";
        const css=selected.map(s=>s+guard).join(",")+"{display:none!important}";
        const parent=document.head||document.documentElement;
        if(!parent)return;
        if(style&&style.isConnected&&style.textContent===css)return;
        clear();
        style=document.createElement("style");
        style.textContent=css;
        parent.appendChild(style);
    }
    browser.runtime.onMessage.addListener((message,sender)=>{
        if(!message||message.kannovaCosmetic!==true||!sender||sender.id!==browser.runtime.id||
            message.host!==host()||typeof message.enabled!=="boolean")return;
        enabled=message.enabled;
        apply();
    });
    document.addEventListener("DOMContentLoaded",apply,{once:true});
    // A BFCache restore can reuse the same document and its style. Recheck
    // page identity without adding continuous work during scroll/playback.
    window.addEventListener("pageshow",apply);
})();
