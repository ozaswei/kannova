(() => {
    const challenge = () => /just a moment|checking your browser|attention required/i.test(document.title)
        || location.pathname.includes("/cdn-cgi/");
    if (challenge()) return;
    // Retry only the initial handshake. Never replay a command or reconnect
    // indefinitely after the native side has acknowledged this document.
    let port=null, connected=false, established=false, suspended=false;
    let retryTimer=0,retries=0, generation=0, firstAttempt=performanceNow();
    const retryDelays=[250,750,1500,3000,5000];
    function performanceNow() { return performance.now(); }
    function post(data) {
        if (!connected || !port) return;
        const current=port;
        try { current.postMessage(data); }
        catch (_) { lost(current,generation); }
    }
    let refused418=false, sent418=false;
    function refusal418() {
        refused418=true;
        if(connected && !suspended && !sent418 && acknowledgedURL===location.href) {
            sent418=true;
            post({accessDenied418:true,url:location.href});
        }
    }
    // Sites sometimes return a successful shell, then show an access-denied
    // dialog. Inspect a bounded set of headings, never inputs or the full DOM.
    function notice418() {
        if(suspended || refused418)return;
        const denied=/^(?:access denied|too many requests|you have been blocked(?: from [a-z0-9.-]+)?|(?:403|429) (?:forbidden|too many requests))(?:$| [|–-] )/i;
        if(denied.test(document.title.trim()))return refusal418();
        if(!/^(www[.])?clutch[.]ca$/i.test(location.hostname))return;
        const blocked=/^you have been blocked from (?:www[.])?clutch[.]ca\b/i;
        // Some versions of the centered notice use plain divs without ARIA.
        const center=document.elementFromPoint(innerWidth/2,innerHeight/2);
        for(let el=center,depth=0;el && depth<4 && el!==document.body;el=el.parentElement,depth++){
            const heading=el.firstElementChild;
            if(heading && !heading.childElementCount && blocked.test(heading.textContent.trim()) &&
               heading.getClientRects().length)return refusal418();
        }
        for(const selector of ['[role=dialog],[aria-modal=true]','h1,h2,h3,h4']){
            const nodes=document.querySelectorAll(selector);
            for(let i=0;i<Math.min(32,nodes.length);i++)
                if(blocked.test(nodes[i].textContent.trim()) && nodes[i].getClientRects().length)return refusal418();
        }
    }
    function cancelRetry() {
        if (retryTimer) clearTimeout(retryTimer);
        retryTimer=0;
    }
    function lost(current,epoch) {
        if (current!==port || epoch!==generation) return;
        globalThis.KannovaVoiceSource399?.stop(false);
        port=null; connected=false;
        clearMediaWait(); reset(); restoreMediaFit(); tv=false; zoom=100; scale();
        if (suspended || established || challenge() || retries>=retryDelays.length
            || performanceNow()-firstAttempt>=12000) return;
        const delay=retryDelays[retries++];
        if(performanceNow()-firstAttempt+delay>12000)return;
        cancelRetry();
        retryTimer=setTimeout(()=>{retryTimer=0;if(!suspended&&!challenge()&&!established)connect();},delay);
    }
    function connect() {
        if (suspended || challenge() || connected) return;
        const epoch=++generation;
        let next;
        try { next=browser.runtime.connectNative("kannova"); }
        catch (_) { lost(null,epoch); return; }
        port=next; connected=true;
        next.onMessage.addListener(msg=>receive(next,epoch,msg));
        next.onDisconnect?.addListener(()=>lost(next,epoch));
        ready();
    }
    const clamp = (n,min,max) => Math.max(min,Math.min(max,n));
    const editable = el => !!el && (el.isContentEditable || el.matches("textarea,select,input:not([type=button],[type=submit],[type=reset],[type=checkbox],[type=radio],[type=file],[type=image])"));
    let editing = false;
    function reportEditor(force = false) {
        const next = editable(document.activeElement);
        if (force || editing !== next) post({editing:next,url:location.href});
        editing = next;
    }
    // No key interception or page key listeners for navigation. Only the native
    // directional commands enter this path. Text goes only to the focused field.
    function type(text) {
        const el = document.activeElement;
        if (!editable(el) || el.matches("select,:disabled,[readonly]") ||
            typeof text !== "string" || !text.length || text.length > 4096) return false;
        return document.execCommand("insertText",false,text);
    }


    // Only an explicit, authenticated native Type request may read the focused
    // editor. Never send values in readiness/focus notifications. Scope the
    // short-lived snapshot to one document and one unchanged editor.
    let editorSnapshot=null, editorExpiry=0;
    function forgetEditor() {
        if (editorExpiry) clearTimeout(editorExpiry);
        editorExpiry=0; editorSnapshot=null;
    }
    const secretHint=/(?:password|passwd|passphrase|passcode|one.?time|verification.?code|security.?code|access.?code|authenticat(?:ion|or).?code|\b(?:otp|2fa|mfa|cvv|cvc|ssn|pin)\b|\bcc\s|credit.?card|card.?number|card.?exp|card.?holder|bank.?account|routing.?number|payment)/i;
    // Credential-bearing addresses and bare PIN/OTP/card-like numeric values
    // are also excluded, including common percent-escaped query names. This
    // is conservative: unlabeled short numeric text may need manual typing.
    const secretQuery=/(?:[?&#;])[^=&?#;]*(?:token|password|passwd|secret|auth|session|credential|signature|otp|code|(?:^|[^a-z])key)(?:[^=&?#;]*)\s*=/i;
    function secretValue(value) {
        if (typeof value!=="string") return true;
        let decoded=value;
        try { decoded=decodeURIComponent(value); } catch (_) {
            decoded=value.replace(/%([0-9a-f]{2})/gi,(_all,h)=>String.fromCharCode(parseInt(h,16)));
        }
        if (secretQuery.test(decoded) || /https?:\/\/[^/\s?#]*@/i.test(decoded)) return true;
        const trimmed=decoded.trim();
        if (/^\d{3,8}$/.test(trimmed)) return true;
        return /^[\d -]+$/.test(trimmed) && /^\d{13,19}$/.test(trimmed.replace(/[ -]/g,""));
    }
    function eligibleEditor(el) {
        if (!el || !el.isConnected || el.ownerDocument!==document || el!==document.activeElement ||
            !editable(el) || el.matches("select,:disabled,[readonly]") ||
            el.getAttribute("aria-readonly")==="true" ||
            el.closest("[inert],[aria-hidden=true],[aria-disabled=true]") || challenge()) return false;
        if(el.checkVisibility && !el.checkVisibility({opacityProperty:true,visibilityProperty:true})) return false;
        if(el===document.body || el===document.documentElement) return false;
        const form = el.form || el.closest("form,[role=form]");
        if (form?.querySelector("input[type=password],[autocomplete=current-password],[autocomplete=new-password]")) return false;
        if (el.matches("input")) {
            // Numeric fields, telephone, and custom widgets can be PIN/card
            // inputs even when not tagged with the correct autocomplete type.
            if (!["text","search","url","email"].includes(el.type) ||
                /^(?:numeric|decimal|tel)$/i.test(el.inputMode || "")) return false;
        } else if (!el.matches("textarea") && !el.isContentEditable) return false;
        const hints=[];
        for (let n=el,i=0;n&&i<3;n=n.parentElement,i++) {
            for (const key of ["autocomplete","name","id","aria-label","placeholder","data-testid","inputmode"])
                hints.push(n.getAttribute(key)||"");
        }
        for (const label of Array.from(el.labels||[]).slice(0,4))
            hints.push((label.textContent||"").slice(0,256));
        for (const id of (el.getAttribute("aria-labelledby")||"").split(/\s+/).slice(0,4))
            if (id) hints.push((document.getElementById(id)?.textContent||"").slice(0,256));
        const style=getComputedStyle(el);
        if (style.webkitTextSecurity && style.webkitTextSecurity!=="none") return false;
        if (secretHint.test(hints.join(" ").replace(/[_-]+/g," "))) return false;
        const autocomplete=(el.getAttribute("autocomplete")||"").toLowerCase().split(/\s+/);
        if(autocomplete.some(v=>v.startsWith("cc-")||["one-time-code","current-password","new-password","transaction-amount","transaction-currency"].includes(v))) return false;
        return true;
    }
    function editorValue(el) {
        if (!eligibleEditor(el)) return null;
        if (!el.isContentEditable) {
            // Email fields may have no Selection API and are therefore not
            // synchronizable; keep the legacy append/type control for them.
            if (typeof el.value!=="string" || el.value.length>4096 || secretValue(el.value) ||
                !Number.isInteger(el.selectionStart) || !Number.isInteger(el.selectionEnd)) return null;
            return {value:el.value,start:el.selectionStart,end:el.selectionEnd,kind:el.matches("textarea")?"textarea":"input",
                direction:el.selectionDirection==="backward"?"backward":"forward"};
        }
        // Only simple, single-line or plaintext editor contents. Rich markup,
        // embedded images, line break nodes and noneditable nested controls
        // must never be flattened by a remote "apply".
        if (el.childElementCount || el.querySelector("[contenteditable=false]")) return null;
        const value=el.textContent || "";
        if(value.length>4096 || /[\r\n]/.test(value) || secretValue(value))return null;
        const sel=document.getSelection();
        if(!sel||sel.rangeCount!==1||!el.contains(sel.anchorNode)||!el.contains(sel.focusNode))return null;
        const offset=(node,n)=>{
            const r=document.createRange();r.selectNodeContents(el);r.setEnd(node,n);return r.toString().length;
        };
        const anchor=offset(sel.anchorNode,sel.anchorOffset),focus=offset(sel.focusNode,sel.focusOffset);
        return {value,start:Math.min(anchor,focus),end:Math.max(anchor,focus),kind:"contenteditable",
            direction:anchor>focus?"backward":"forward"};
    }
    function readEditor() {
        forgetEditor();
        const el=document.activeElement, info=editorValue(el);
        if (!info || !crypto?.getRandomValues) return null;
        const token=Array.from(crypto.getRandomValues(new Uint8Array(16)),x=>x.toString(16).padStart(2,"0")).join("");
        editorSnapshot={el,token,...info,url:location.href,until:performance.now()+90000};
        editorExpiry=setTimeout(forgetEditor,90000);
        return {token,...info};
    }
    function setEditorSelection(el,start,end,direction) {
        if (!el.isContentEditable) { el.setSelectionRange(start,end,direction); return; }
        const walker=document.createTreeWalker(el,NodeFilter.SHOW_TEXT);
        const at=offset=>{
            let n,node;
            walker.currentNode=el;
            while((n=walker.nextNode())) {
                if(offset<=n.data.length)return [n,offset];
                offset-=n.data.length;node=n;
            }
            return node?[node,node.data.length]:[el,0];
        };
        const a=at(start),b=at(end);
        const sel=document.getSelection();
        if(direction==="backward")sel.setBaseAndExtent(b[0],b[1],a[0],a[1]);
        else sel.setBaseAndExtent(a[0],a[1],b[0],b[1]);
    }
    function applyEditor(msg) {
        const snapshot=editorSnapshot;
        // Consume immediately, including failed attempts, to avoid replay.
        forgetEditor();
        if (!snapshot || msg.token!==snapshot.token || snapshot.url!==location.href ||
            snapshot.until<performance.now() || snapshot.el!==document.activeElement ||
            typeof msg.value!=="string" || msg.value.length>4096 || secretValue(msg.value) ||
            !Number.isInteger(msg.start) || !Number.isInteger(msg.end) ||
            msg.start<0 || msg.end<msg.start || msg.end>msg.value.length) return false;
        const el=snapshot.el, now=editorValue(el);
        if(!now || now.value!==snapshot.value || now.start!==snapshot.start || now.end!==snapshot.end) return false;
        if (!el.isContentEditable && el.maxLength>=0 && msg.value.length>el.maxLength) return false;
        if ((el.isContentEditable || el.matches("input")) && /[\r\n]/.test(msg.value)) return false;
        const direction=msg.direction==="backward"?"backward":"forward";
        if(msg.value!==snapshot.value) {
            setEditorSelection(el,0,now.value.length,"forward");
            const ok=document.execCommand(msg.value.length?"insertText":"delete",false,msg.value);
            const result=editorValue(el);
            if(!ok || !result || result.value!==msg.value) {
                if(result?.value===snapshot.value) setEditorSelection(el,snapshot.start,snapshot.end,snapshot.direction);
                return false;
            }
        }
        setEditorSelection(el,msg.start,msg.end,direction);
        return true;
    }

    // Restore the exact inline declaration after switching to original scale or
    // leaving focus. Respect any inline replacement made by the website itself.
    function override(el,property,value) {
        const hadStyle = el.hasAttribute("style");
        const s = el.style, original = s.getPropertyValue(property), priority = s.getPropertyPriority(property);
        s.setProperty(property,value,"important");
        const applied = s.getPropertyValue(property);
        return () => {
            if (s.getPropertyValue(property) !== applied || s.getPropertyPriority(property) !== "important") return;
            if (original) s.setProperty(property,original,priority);
            else s.removeProperty(property);
            if (!hadStyle && el.getAttribute("style") === "") el.removeAttribute("style");
        };
    }
    let tv = false, desktop = true, zoom = 100, effective = 100, restoreZoom, resizeFrame;
    let fitFrame, fitted, restoreFit;
    // The desktop chat uses several independent columns. Limit the denser fit
    // to those screens so login, QR codes, consent and other pages stay legible.
    function desktopChat() {
        return tv && desktop && /^(?:(?:www|ptb|canary)\.)?discord\.com$/.test(location.hostname)
            && /^\/(?:channels|app)(?:\/|$)/.test(location.pathname);
    }
    // Measure the natural desktop layout only at lifecycle/resize boundaries.
    // Ignore horizontal scrollers and oversized off-canvas drawers. Never fight
    // pinch zoom, manual page size, mobile layout, or a site's own CSS zoom.
    let measuredFit = 100, fitDirty = true;
    function handheldFit() {
        if (!document.body || !document.documentElement) return 100;
        if (!fitDirty) return measuredFit;
        fitDirty = false;
        const root = document.documentElement;
        if (restoreZoom) { restoreZoom(); restoreZoom = null; effective = 100; }
        const natural = parseFloat(getComputedStyle(root).zoom);
        if (natural && natural !== 1) return measuredFit = 100;
        const width = root.clientWidth || innerWidth;
        let needed = Math.max(root.scrollWidth, document.body.scrollWidth);
        // A fixed header can be wider even when the document clips overflow.
        const header = document.querySelector('header,[role=banner],#header');
        if (header && header.clientWidth && header.clientWidth >= width*.66 &&
            !/^(scroll|auto|overlay)$/.test(getComputedStyle(header).overflowX)) {
            const rect=header.getBoundingClientRect();
            if (rect.left>=-1 && rect.left<width*.25 && rect.height>0 && rect.height<innerHeight*.55)
                needed=Math.max(needed,header.scrollWidth+rect.left);
        }
        return measuredFit = width>0 && needed>width+3 && needed<=width*1.45
            ? clamp(Math.floor(width*100/needed),70,100) : 100;
    }
    function autoFit() {
        if (!desktop || innerWidth <= 0) return 100;
        if (!tv) return handheldFit();
        // Gecko's runtime density override has already been applied. Never
        // divide by pixel ratio again or represent a 4K panel as a 4K DOM.
        if (!desktopChat()) return clamp(Math.round(innerWidth / 12.8),75,100);
        // Use a 1536x810 desktop workspace. Ignore transient IME-height
        // changes on short, wide screens while a text field has focus.
        const width = innerWidth / 15.36;
        const height = innerHeight > 0 && !editable(document.activeElement)
            ? Math.max(width * .88, innerHeight / 8.1) : width;
        return clamp(Math.round(Math.min(width, height)),55,100);
    }
    function unfit() {
        if (fitFrame) cancelAnimationFrame(fitFrame);
        if (restoreFit) restoreFit();
        fitFrame = fitted = restoreFit = null;
    }
    function fitWorkspace() {
        if (mediaFit || !desktopChat() || effective === 100 || document.fullscreenElement || challenge()) {
            unfit();
            return;
        }
        const mount = document.getElementById("app-mount");
        if (mount === fitted || fitFrame) return;
        unfit();
        if (!mount) return;
        // CSS zoom does not resize 100vw/100vh. Repair only a mount that
        // actually has that mismatch. Leave correctly fitted desktop layouts alone.
        fitFrame = requestAnimationFrame(() => {
            fitFrame = null;
            if (!mount.isConnected || !desktopChat() || challenge() || document.fullscreenElement) return;
            const bounds = mount.getBoundingClientRect(), undo = [];
            const mismatch = (size, extent) => Math.abs(size - extent) > 2 &&
                Math.abs(size - extent * effective / 100) <= 3;
            if (mismatch(bounds.width, innerWidth)) undo.push(override(mount,"width",10000 / effective + "vw"));
            if (mismatch(bounds.height, innerHeight)) undo.push(override(mount,"height",10000 / effective + "vh"));
            if (undo.length) {
                fitted = mount;
                restoreFit = () => { for (const restore of undo.reverse()) restore(); };
            }
        });
    }
    function scale() {
        const root = document.documentElement;
        if (!root) return;
        const previous = effective;
        const pct = document.fullscreenElement || challenge() ? 100 : zoom || autoFit();
        if (effective !== pct) {
            restoreMediaFit(); unfit();
            if (restoreZoom) restoreZoom();
            restoreZoom = pct === 100 ? null : override(root,"zoom",String(pct / 100));
            effective = pct;
        }
        if(previous!==effective)post({scalePct:effective,url:location.href});
        fitWorkspace();
    }
    function resize() {
        fitDirty = true;
        if ((!zoom || desktopChat()) && !resizeFrame) resizeFrame = requestAnimationFrame(() => {
            resizeFrame = 0;
            scale();
        });
    }
    let acknowledgedURL;
    function configure(config) {
        if (zoom!==config.zoom || tv!==config.tv || desktop!==config.desktop) fitDirty=true;
        if (typeof config.tv === "boolean") tv = config.tv;
        if (typeof config.desktop === "boolean") desktop = config.desktop;
        if (config.zoom === 0 || (Number.isFinite(config.zoom) && config.zoom >= 50 && config.zoom <= 200))
            zoom = config.zoom;
        scale();
    }

    let selected = null, restoreOutline;
    function clear() {
        if (restoreOutline) restoreOutline();
        restoreOutline = selected = null;
    }
    function mark(el) {
        if (selected === el) return;
        clear();
        selected = el;
        // Virtual focus avoids opening the soft keyboard on the way past an input.
        const undo = override(el,"outline","3px solid #c4a5ff");
        const offset = override(el,"outline-offset","-3px");
        restoreOutline = () => { offset(); undo(); };
    }
    function rect(el) {
        const r = el.getBoundingClientRect();
        const x = (r.left+r.right)/2, y = (r.top+r.bottom)/2;
        if (r.width < 3 || r.height < 3 || x < 0 || x >= innerWidth || y < 0 || y >= innerHeight) return null;
        return {x,y,w:r.width,h:r.height};
    }
    function exposed(el,r) {
        if (!r || !el.isConnected || el.closest("[inert],[aria-hidden=true],[aria-disabled=true],:disabled")) return false;
        if (el.checkVisibility && !el.checkVisibility({opacityProperty:true,visibilityProperty:true})) return false;
        return el.contains(document.elementFromPoint(r.x,r.y));
    }
    function activeScope() {
        const panels = snapshot().panels;
        for (let i=panels.length-1; i>=0; --i) {
            const p = panels[i];
            if (exposed(p,rect(p))) return p;
        }
        return document;
    }
    function active(scope) {
        if (selected && (!scope.contains(selected) || !exposed(selected,rect(selected)))) clear();
        if (selected) return selected;
        const el = document.activeElement;
        return el && el!==document.body && el!==document.documentElement && scope.contains(el) && exposed(el,rect(el)) ? el : null;
    }
    const axisProp=a=>a==="x"?"scrollLeft":"scrollTop";
    const axisSize=a=>a==="x"?"clientWidth":"clientHeight";
    const axisMax=a=>a==="x"?"scrollWidth":"scrollHeight";
    const styleOf=el=>el.ownerDocument.defaultView.getComputedStyle(el);
    function containingAncestor(el) {
        if(!el)return null;
        if(el.parentElement)return el.parentElement;
        let f;try{f=el.ownerDocument.defaultView.frameElement;}catch(_){return null;}
        return f || null;
    }
    function scopeContains(scope,el) {
        // A same-origin child document can be part of the target scope.
        // Avoid using top.Document.contains() on foreign frame descendants.
        for(let n=el,depth=0;n&&depth<80;depth++,n=containingAncestor(n))
            if(scope===n||scope===n.ownerDocument||scope.contains(n))return true;
        return false;
    }
    function hasRange(panel,axis) {
        return panel[axisMax(axis)]>panel[axisSize(axis)]+1;
    }
    const overflowKey = axis => axis==="x"?"overflowX":"overflowY";
    function viewportOverflow(d,axis) {
        const root=d.documentElement, body=d.body, key=overflowKey(axis);
        const rootStyle=styleOf(root);
        // HTML propagates body overflow to viewport only while *both* root
        // overflow axes are visible. An explicit root lock must stay locked.
        const propagated=body&&rootStyle.overflowX==="visible"&&rootStyle.overflowY==="visible";
        return {value:propagated?styleOf(body)[key]:rootStyle[key],propagated};
    }
    function scrollable(panel,axis) {
        if(!panel || !hasRange(panel,axis))return false;
        const d=panel.ownerDocument;
        if(panel===d.scrollingElement)return !/^(hidden|clip)$/.test(viewportOverflow(d,axis).value);
        if(panel===d.body && viewportOverflow(d,axis).propagated)return false;
        return /^(auto|scroll|overlay)$/.test(styleOf(panel)[overflowKey(axis)]);
    }
    function blockingScope(doc) {
        // Native modal and explicitly modal ARIA dialogs isolate input.
        // Ordinary role=dialog or dialog.show() must not trap the page.
        let modal;
        try { modal=doc.querySelector("dialog:modal"); } catch (_) {}
        if(modal && modal.isConnected)return modal;
        const all=doc.querySelectorAll("dialog[open],[role=dialog],[role=alertdialog],[aria-modal=true]");
        const w=doc.defaultView;
        for(let i=Math.min(all.length,128)-1;i>=0;i--) {
            const p=all[i],r=p.getBoundingClientRect(),style=styleOf(p);
            if(r.width<=0||r.height<=0||style.display==="none"||style.visibility==="hidden")continue;
            if(p.getAttribute("aria-modal")==="true"||
                (style.position==="fixed"&&r.width>=w.innerWidth*.88&&r.height>=w.innerHeight*.88))
                return p;
        }
        return doc;
    }
    function ancestor(el,scope,axis="y") {
        for (let n=el,depth=0;n&&depth++<80&&scopeContains(scope,n);n=containingAncestor(n)) {
            if(scrollable(n,axis))return n;
            if(n===scope)break;
        }
        return null;
    }
    function limits(panel,axis="y") {
        const range = Math.max(0,panel[axisMax(axis)]-panel[axisSize(axis)]),s=styleOf(panel);
        // Bottom-anchored chat lists and right-to-left carousels can expose
        // negative scroll offsets. Row-reverse inverts the inline direction.
        const reversed=axis==="y"
            ? s.display.includes("flex")&&s.flexDirection==="column-reverse"
            : (s.direction==="rtl")!==(s.display.includes("flex")&&s.flexDirection==="row-reverse");
        return reversed ? [-range,0] : [0,range];
    }
    function canMove(panel,sign,axis="y") {
        const [min,max]=limits(panel,axis),position=panel[axisProp(axis)];
        return sign<0 ? position>min+1 : position<max-1;
    }
    function childHit(doc,x,y) {
        let hit=doc.elementFromPoint(x,y),localScope=doc,opaqueFrame=false;
        // Descend only into same-origin, non-protected frames. Never inspect
        // foreign challenge or media frames. A bounded depth avoids cycles or
        // expensive frame traversal during bursts of gestures.
        for(let n=0;n<4&&hit&&hit.tagName==="IFRAME";n++) {
            let child,w,bounds,href;
            try {
                child=hit.contentDocument;w=child?.defaultView;
                if(!child || !w || (w.origin!==window.origin)) {opaqueFrame=true;break;}
                href=w.location.href;
                if (/(?:\/cdn-cgi\/|cloudflare\.com|accounts\.google\.com)/i.test(href) ||
                    /just a moment|checking your browser|attention required/i.test(child.title)) {opaqueFrame=true;break;}
                bounds=hit.getBoundingClientRect();
                const sx=bounds.width/hit.offsetWidth,sy=bounds.height/hit.offsetHeight;
                if(!(sx>0&&sy>0))break;
                x=(x-bounds.left)/sx-hit.clientLeft;y=(y-bounds.top)/sy-hit.clientTop;
                if(x<0||y<0||x>=w.innerWidth||y>=w.innerHeight)break;
            }catch(_){opaqueFrame=true;break;}
            const next=child.elementFromPoint(x,y);
            if(!next)break;
            hit=next;
            // If this child has a blocking modal, respect its scope.
            localScope=blockingScope(child);
            if(localScope!==child&&!localScope.contains(hit))hit=localScope;
        }
        return {hit,localScope,opaqueFrame};
    }
    function chainTarget(el,scope,axis,sign,anchor) {
        let first=null;
        for(let n=el,depth=0;n&&depth++<80&&scopeContains(scope,n);n=containingAncestor(n)) {
            if(scrollable(n,axis)) {
                if(!first){first=n;if(anchor)anchor.panel=n;}
                if(canMove(n,sign,axis))return n;
                const b=styleOf(n)[axis==="x"?"overscrollBehaviorX":"overscrollBehaviorY"];
                if(b==="contain"||b==="none")return n; // stop chaining at modal or isolated carousel
            }
            if(n===scope)break;
        }
        return first;
    }
    function target(scope,base,x,y,axis="y",sign=1,anchor) {
        const pointed=(x,y)=>childHit(document,x*innerWidth,y*innerHeight);
        if(Number.isFinite(x)&&Number.isFinite(y)) {
            const {hit,localScope,opaqueFrame}=pointed(clamp(x,.001,.999),clamp(y,.001,.999));
            if(opaqueFrame)return null; // don't unexpectedly scroll behind an opaque child
            if(scopeContains(scope,hit)) {
                const limit=localScope.nodeType===9?scope:localScope;
                // Actual hit testing always wins, never guess another panel
                // when the cursor is over a short/non-scrollable section.
                return chainTarget(hit,limit,axis,sign,anchor);
            }
            // Pointer outside a blocking modal: target modal itself where
            // possible, not a sibling page or an unrelated background list.
            if(scope!==document)return chainTarget(scope,scope,axis,sign);
            return null;
        }
        const current=chainTarget(base,scope,axis,sign);
        if(current)return current;
        // Coordinate-free Focus Mode may use the centered visible region.
        for (const px of [.5,.24,.76]) {
            const hit=pointed(px,.5);
            if(hit.opaqueFrame || !scopeContains(scope,hit.hit))continue;
            const panel=chainTarget(hit.hit,scope,axis,sign);
            if(panel)return panel;
        }
        if(scope!==document)return chainTarget(scope,scope,axis,sign);
        const root=document.scrollingElement;
        return scrollable(root,axis)?root:null;
    }

    // One RAF loop for both axes. Coalescing, bounded pending movement, and
    // reduced-motion compliance keep motion responsive without idle polling.
    let motions=new Map(), frame=0;
    // A continuous gesture keeps its starting pane even when the content
    // under the cursor moves. Input packets drive expiry. No idle polling.
    const held = {x:null,y:null};
    function releaseScroll() { held.x=held.y=null; }
    function pointerTarget(scope,base,msg,axis,amount,now) {
        const old=held[axis], sign=Math.sign(amount);
        const reuse=old && old.scope===scope && now-old.at<480 &&
            Math.hypot((msg.x-old.x)*innerWidth,(msg.y-old.y)*innerHeight)<18 &&
            old.panel.isConnected && scopeContains(scope,old.panel) &&
            scrollable(old.panel,axis) &&
            old.panel.ownerDocument===document;
        // Remember the deepest scrolling ancestor, even if an edge sends this
        // packet to its parent. Re-evaluate overscroll containment on reversal.
        // Child frames may navigate independently, so hit-test those anew.
        const anchor={};
        const panel=reuse ? (canMove(old.panel,sign,axis) ? old.panel :
            chainTarget(old.panel,scope,axis,sign)) : target(scope,base,msg.x,msg.y,axis,sign,anchor);
        held[axis]=panel ? {panel:reuse?old.panel:(anchor.panel||panel),scope,at:now,
            x:reuse?old.x:msg.x,y:reuse?old.y:msg.y} : null;
        return panel;
    }
    function stop() {
        releaseScroll();
        if(frame)cancelAnimationFrame(frame);
        frame=0;motions.clear();
    }
    function advance(now) {
        frame=0;
        if(document.hidden||challenge()){stop();return;}
        const changes=new Map();
        for(const [axis,m] of motions) {
            if(!m.panel.isConnected||!scopeContains(document,m.panel)) {motions.delete(axis);continue;}
            const {panel,from,to,start}=m;
            // Re-clamp against changing content geometry.
            const t=clamp((now-start)/105,0,1);
            const pos=clamp(from+(to-from)*(1-(1-t)**3),...limits(panel,axis));
            if(!changes.has(panel))changes.set(panel,{behavior:"instant"});
            changes.get(panel)[axis==="x"?"left":"top"]=pos;
            if(t>=1)motions.delete(axis);
        }
        for(const [panel,opt] of changes)panel.scrollTo(opt);
        if(motions.size)frame=requestAnimationFrame(advance);
    }
    function scroll(panel,amount,axis="y") {
        if(!panel||!Number.isFinite(amount)||amount===0)return false;
        const from=panel[axisProp(axis)];
        const win=panel.ownerDocument.defaultView;
        const extent=Math.min(panel[axisSize(axis)],(axis==="x"?win.innerWidth:win.innerHeight)/(panel.currentCSSZoom||effective/100));
        const old=motions.get(axis);
        const carry=old&&old.panel===panel&&Math.sign(old.to-from)===Math.sign(amount)?clamp(old.to-from,-extent*.24,extent*.24):0;
        motions.delete(axis);
        const to=clamp(from+extent*clamp(amount,-.85,.85)+carry,...limits(panel,axis));
        if(Math.abs(to-from)<.5)return false;
        if(matchMedia("(prefers-reduced-motion: reduce)").matches)
            panel.scrollTo({[axis==="x"?"left":"top"]:to,behavior:"instant"});
        else {
            motions.set(axis,{panel,from,to,start:performance.now()});
            if(!frame)frame=requestAnimationFrame(advance);
        }
        return true;
    }

    const selectable = "a[href],button,input:not([type=hidden]),textarea,select,summary,[tabindex]:not([tabindex='-1']),[contenteditable=true],[role=button],[role=link],[role=tab],[role=option],[role=menuitem],[role=treeitem],[role=checkbox],[role=switch],[role=radio]";
    // During a burst of arrow presses, reuse the candidate list until the DOM
    // structure changes. There is no ongoing observer, timer or frame loop at idle.
    let cache, expiry;
    function release() {
        if (cache) {
            cache.observer.disconnect();
            cache=null;
            clearTimeout(expiry);
        }
    }
    function snapshot() {
        if (!cache) {
            const observer = new MutationObserver(changes => {
                // Chat clocks and typing indicators frequently replace text nodes.
                // Only selector membership changes require a fresh element list.
                for (const c of changes) {
                    if (c.type === "attributes") { release(); break; }
                    for (const nodes of [c.addedNodes,c.removedNodes])
                        for (const node of nodes) if (node.nodeType === 1) { release(); return; }
                }
            });
            observer.observe(document,{subtree:true,childList:true,attributes:true,
                attributeFilter:["open","role","aria-modal","tabindex","contenteditable","href","type"]});
            cache={observer,panels:document.querySelectorAll("dialog[open],[role=dialog],[role=alertdialog],[aria-modal=true]")};
        }
        clearTimeout(expiry);
        expiry=setTimeout(release,450);
        return cache;
    }
    function candidates(scope,base) {
        const data=snapshot();
        if (data.scope!==scope) {
            data.scope=scope;
            data.list=scope.querySelectorAll(selectable);
        }
        const list = cache.list;
        // Bound layout reads on giant feeds. Center the search near the current item.
        if (list.length <= 320) return list;
        const around = base || document.elementFromPoint(innerWidth/2,innerHeight/2);
        let pivot = 0;
        if (around) {
            let lo=0,hi=list.length;
            while (lo<hi) {
                const mid = (lo+hi)>>>1;
                if (list[mid].compareDocumentPosition(around) & Node.DOCUMENT_POSITION_FOLLOWING) lo=mid+1;
                else hi=mid;
            }
            pivot=lo;
        }
        const start=clamp((pivot||0)-160,0,list.length-320);
        return Array.prototype.slice.call(list,start,start+320);
    }
    function nearest(scope,base,dir,panel) {
        const start=base && rect(base);
        const vertical = dir==="up" || dir==="down";
        const sign = dir==="up" || dir==="left" ? -1 : 1;
        const lock = panel && canMove(panel,sign);
        const options = [];
        // A vertical move inside a long scrollable list cannot select an
        // unrelated channel or sidebar. Query just that list when locked.
        for (const el of candidates(lock ? panel : scope,base)) {
            if (el===base) continue;
            const r=rect(el);
            if (!r) continue;
            let score;
            if (!start) score = r.y*innerWidth + r.x;
            else {
                const travel = sign*(vertical ? r.y-start.y : r.x-start.x);
                if (travel < 3) continue;
                const cross = Math.abs(vertical ? r.x-start.x : r.y-start.y);
                const overlap = (vertical ? r.w+start.w : r.h+start.h)/2;
                const gap = Math.max(0,cross-overlap);
                score = travel + cross*.3 + gap*3 + (cross>overlap ? 120 : 0);
            }
            options.push({el,r,score});
        }
        options.sort((a,b)=>a.score-b.score);
        for (const o of options) if (exposed(o.el,o.r)) return o.el;
        return null;
    }
    let lastDir, lastAt = 0, lastPanel=null, scrollLatch=null;
    const recentPanels={x:null,y:null};
    function navigate(msg) {
        const dir = msg.nav;
        if (dir==="scale") { configure(msg); return true; }
        if (dir==="clear") { reset(); return true; }
        if (dir==="media") return mediaAction(msg.action);
        if (document.hidden || !document.body) return false;
        if (dir==="readEditor") return readEditor();
        if (dir==="applyEditor") return applyEditor(msg);
        if (dir==="text") return type(msg.text);
        if (dir==="blur") {
            if (editable(document.activeElement)) document.activeElement.blur();
            reportEditor(true);
            return true;
        }
        if (document.fullscreenElement) return false;
        const now=performance.now(),repeat=Number(msg.repeat)||0;
        if (repeat && lastDir===dir && now-lastAt<75) return true;
        const isScroll=dir==="scroll"||dir==="top"||dir==="bottom";
        const scope=isScroll?blockingScope(document):activeScope(),base=active(scope);
        if (dir==="top"||dir==="bottom") {
            // Keep the last scrolling pane at an unchanged pointer for a
            // bounded interval even if a different pane moves under it.
            const sign=dir==="top"?-1:1;
            const latched=scrollLatch;
            const samePoint=latched&&Number.isFinite(msg.x)&&Number.isFinite(msg.y)&&
                Math.abs(msg.x-latched.x)<.002&&Math.abs(msg.y-latched.y)<.002;
            const root=scope===document && msg.page===true && scrollable(document.scrollingElement,"y");
            const panel=root ? document.scrollingElement : samePoint&&now-latched.at<12000&&latched.scope===scope&&
                latched.panel?.isConnected&&scopeContains(scope,latched.panel)&&scrollable(latched.panel,"y")
                ?latched.panel:target(scope,base,msg.x,msg.y,"y",sign);
            if(!panel)return false;
            stop(); clear();
            const edge=limits(panel,"y")[sign<0?0:1];
            panel.scrollTo({top:edge,behavior:"instant"});
            scrollLatch={panel,x:msg.x,y:msg.y,scope,at:now};
            return true;
        }
        if (dir==="scroll") {
            const focused=!Number.isFinite(msg.x)||!Number.isFinite(msg.y);
            let handled=false;
            const dx=Number.isFinite(msg.dx)?msg.dx:msg.horizontal;
            const dy=Number.isFinite(msg.dy)?msg.dy:msg.amount;
            for(const [axis,amount] of [["x",dx],["y",dy]]) {
                if(!Number.isFinite(amount)||amount===0)continue;
                const remembered=recentPanels[axis];
                // In coordinate-free mode, stay in the last panel until its
                // scope changes, re-evaluating chaining at its boundaries.
                const reuse=focused&&remembered&&remembered.isConnected&&scopeContains(scope,remembered);
                const panel=reuse?chainTarget(remembered,scope,axis,Math.sign(amount)):
                    focused ? target(scope,base,msg.x,msg.y,axis,Math.sign(amount)) :
                    pointerTarget(scope,base,msg,axis,amount,now);
                if(focused)held[axis]=null;
                recentPanels[axis]=panel;
                if(axis==="y"){
                    lastPanel=panel===document.scrollingElement?null:panel;
                    scrollLatch=panel?{panel,x:msg.x,y:msg.y,scope,at:now}:null;
                }
                handled=scroll(panel,amount,axis)||handled;
            }
            clear();
            return handled;
        }
        releaseScroll(); lastPanel=recentPanels.x=recentPanels.y=null;
        if (editable(document.activeElement)) return false;
        if (dir==="ok") {
            stop();
            if (!base) {
                const first=nearest(scope,null,"down",null);
                if (first) mark(first);
                return !!first;
            }
            clear();
            base.focus({preventScroll:true});
            if (base.isConnected && base.click) base.click();
            // Some role=button elements are not natively focusable. Preserve
            // the navigation anchor if a click leaves the page unchanged.
            if (document.activeElement===document.body && base.isConnected && !editable(base)) mark(base);
            return true;
        }
        if (!["up","down","left","right"].includes(dir)) return false;
        lastDir=dir;
        lastAt=now;
        const vertical=dir==="up" || dir==="down";
        const panel=vertical ? ancestor(base,scope) : null;
        // Once a short sidebar fits without its own scrollbar, vertical moves
        // should still search its neighbors before scanning a long adjacent feed.
        const column = vertical && base && !panel && desktopChat() &&
            base.closest("nav,aside,main,[role=navigation],[role=tree],[role=listbox]");
        const local = column && scope.contains(column) && column!==scope
            ? nearest(column,base,dir,null) : null;
        const next=local || nearest(scope,base,dir,panel);
        if (next) { stop(); mark(next); return true; }
        if (!vertical) return false;
        const sign=dir==="up"?-1:1;
        return scroll(panel || target(scope,base,undefined,undefined,"y",sign),sign*clamp(.105+repeat*.009,.105,.24));
    }
    function reset() { clear(); stop(); release(); forgetEditor(); scrollLatch=null; lastDir=null; lastPanel=recentPanels.x=recentPanels.y=null; }
    async function receive(current,epoch,msg) {
        if(!connected||current!==port||epoch!==generation||suspended)return;
        changed();
        if (msg.url !== location.href || challenge()) {
            if (msg.id) post({id:msg.id,value:null});
            return;
        }
        // Once any native configuration or operation has arrived, retrying
        // this connection could replay state or act on stale user input.
        established=true; cancelRetry();
        const url=location.href;
        if(msg.resumeVoice417){
            if(window===top && location.origin==="https://discord.com" && location.pathname.startsWith("/channels/")){
                for(const el of document.querySelectorAll("audio,video")){
                    if(!el.paused||el.muted||!el.srcObject?.getAudioTracks?.().some(t=>t.readyState==="live"&&t.enabled))continue;
                    try{await el.play();}catch(_){}
                }
            }
            return;
        }
        if(msg.voice399){globalThis.KannovaVoiceSource399?.receive(msg,post);return;}
        try {
            if (msg.config) { configure(msg.config); acknowledgedURL = msg.url; }
            const result = msg.nav ? await navigate(msg) : await browser.runtime.sendMessage(msg);
            if (msg.config && current===port && epoch===generation && url===location.href &&
                (result?.accessDenied418 || refused418))refusal418();
            if (msg.id&&current===port&&epoch===generation&&!suspended&&url===location.href)
                post({id:msg.id,value:result===undefined||typeof result==="number"&&!Number.isFinite(result) ? null : result});
        } catch (_) { if (msg.id&&current===port&&epoch===generation&&!suspended&&url===location.href) post({id:msg.id,value:null}); }
    }
    const ready = () => {
        if (challenge()) { scale(); return; }
        // Retry early handshakes only until the native side has acknowledged
        // this URL. Avoid repeating filter sync at DOMContentLoaded/pageshow.
        if (acknowledgedURL === location.href) { reportEditor(); scale(); return; }
        post({ready:true,url:location.href});
        reportEditor(true);
        scale();
        post({scalePct:effective,url:location.href});
    };
    let lastURL=location.href;
    function changed() {
        if (lastURL===location.href) return;
        globalThis.KannovaVoiceSource399?.stop();
        lastURL=location.href;seekReset();
        clearMediaWait(); restoreMediaFit(); unfit(); reportedState=""; reportedAt=-Infinity;
        reset();
        ready();
    }
    // User-requested controls for visible same-origin HTML5 media. Cross-origin
    // players remain opaque. A fullscreen-permitted top-level iframe can be
    // visually fitted by its own parent without touching its media internals.
    // A native YouTube seek can end in a fatal MediaSource error. Do not
    // reload blob URLs or touch streams that are merely buffering. Allow
    // one same-video timestamp recovery per real scrub, never on load.
    let scrubUntil=0, lastRetry=-Infinity, seek=null, seekTimer=0;
    const watchPage=()=>location.protocol==="https:"&&
        /^(www\.|m\.)?youtube\.com$/.test(location.hostname)&&location.pathname==="/watch"&&
        /^[A-Za-z0-9_-]{11}$/.test(new URL(location.href).searchParams.get("v")||"");
    const regularVideo=v=>watchPage()&&!challenge()&&v?.isConnected&&
        Number.isFinite(v.duration)&&v.duration>0&&v.closest?.("#movie_player")&&!v.closest(".ad-showing");
    function seekReset(){clearTimeout(seekTimer);seek=null;scrubUntil=0;}
    function markSeek(v,target){
        if(!regularVideo(v)||!Number.isFinite(target)||target<0||target>=v.duration)return;
        seek={v,url:location.href,target,at:performance.now()};
    }
    function retryAt(position){
        const url=new URL(location.href);
        url.searchParams.set("t",Math.max(0,Math.floor(position))+"s");
        if(/^#t=/.test(url.hash))url.hash="";
        seekReset();lastRetry=performance.now();
        if(url.href===location.href)location.reload();else location.replace(url.href);
    }
    function fatalSeek(v,code){
        const pending=seek;
        if(!pending||pending.v!==v||![2,3].includes(code))return;
        clearTimeout(seekTimer);
        seekTimer=setTimeout(()=>{
            if(refused418||seek!==pending||pending.url!==location.href||!watchPage()||challenge()||document.hidden||
                !v.isConnected||v.error?.code!==code||v.closest?.(".ad-showing")||
                performance.now()-pending.at>15000||performance.now()-lastRetry<60000)return;
            retryAt(pending.target);
        },1800);
    }
    for(const kind of ["pointerdown","pointerup","keydown"])document.addEventListener(kind,event=>{
        if(!event.isTrusted||!watchPage()||!event.target?.closest?.("#movie_player .ytp-progress-bar, #movie_player .ytp-progress-bar-container, #movie_player [role=slider]"))return;
        if(kind==="keydown"&&!["ArrowRight","ArrowLeft","Home","End"].includes(event.key))return;
        scrubUntil=performance.now()+2500;
    },true);
    document.addEventListener("seeking",event=>{
        if(event.isTrusted&&scrubUntil>performance.now())markSeek(event.target,event.target.currentTime);
    },true);
    document.addEventListener("playing",event=>{if(seek&&seek.v===event.target)seekReset();},true);
    let mediaFit=null;
    function restoreMediaFit() {
        const f=mediaFit; mediaFit=null;
        if(f)for(const restore of f.undo.reverse())restore();
    }
    function safeMediaURL(value) {
        try {
            const u=new URL(value,location.href),h=u.hostname.toLowerCase();
            return /^https?:$/.test(u.protocol)&&!u.username&&!u.password&&
                !/(^|\.)(?:accounts\.google\.com|cloudflare\.com|hcaptcha\.com|recaptcha\.net)$/.test(h)&&
                !/(?:\/cdn-cgi\/|\/recaptcha\/|\/captcha\/|\/challenge\/|\/oauth\/|\/authorize(?:\/|$)|\/login(?:\/|$))/.test(u.pathname);
        }catch(_){return false;}
    }
    function frameFullscreen(frame,sameOrigin=false) {
        const d=frame.ownerDocument;
        if(d.fullscreenEnabled===false)return false;
        const src=frame.getAttribute("src");
        if(!src||!safeMediaURL(src)||frame.hasAttribute("sandbox"))return false;
        const allow=(frame.getAttribute("allow")||"").split(";").map(v=>v.trim().split(/\s+/));
        const policy=allow.find(v=>v[0]==="fullscreen");
        if(policy) {
            const values=policy.slice(1).map(v=>v.replace(/^['"]|['"]$/g,""));
            if(values.includes("none"))return false;
            const origin=new URL(src,d.baseURI).origin;
            if(values.length&&!values.includes("*")&&!values.includes("src")&&
                !(values.includes("self")&&origin===d.location.origin)&&!values.includes(origin))return false;
        }else if(!frame.hasAttribute("allowfullscreen")&&!sameOrigin)return false;
        const feature=frame.permissionsPolicy||frame.featurePolicy;
        if(feature?.allowsFeature && !feature.allowsFeature("fullscreen"))return false;
        return true;
    }
    function mediaBounds(el) {
        const r=el.getBoundingClientRect(),w=el.ownerDocument.defaultView;
        if(!(r.width>=32&&r.height>=24&&r.right>0&&r.bottom>0&&r.left<w.innerWidth&&r.top<w.innerHeight))return 0;
        const style=styleOf(el);if(style.visibility==="hidden"||style.display==="none"||Number(style.opacity)===0)return 0;
        return Math.min(r.width,w.innerWidth)*Math.min(r.height,w.innerHeight);
    }
    function findMedia() {
        const queue=[{d:document,depth:0,outer:null,full:true}],seen=new Set(),videos=[],frames=[];
        let examined=0,frameCount=0;
        while(queue.length&&seen.size<24&&examined<128) {
            const item=queue.shift(),d=item.d;
            if(seen.has(d))continue;seen.add(d);
            if(blockingScope(d)!==d)continue;
            const list=d.querySelectorAll("video");
            for(let i=0;i<list.length&&examined++<128;i++){
                const el=list[i],area=mediaBounds(el);
                if(area)videos.push({el,area,outer:item.outer,full:item.full});
            }
            if(item.depth>=4)continue;
            const embeds=d.querySelectorAll("iframe");
            for(let i=0;i<embeds.length&&frameCount++<64;i++){
                const f=embeds[i],area=mediaBounds(f),src=f.getAttribute("src");
                if(!area||!src||!safeMediaURL(src)||f.hasAttribute("sandbox"))continue;
                const allowed=item.full&&frameFullscreen(f);
                try{
                    const child=f.contentDocument,w=child?.defaultView;
                    if(child&&w?.origin===window.origin&&safeMediaURL(w.location.href)&&
                        !/just a moment|checking your browser|attention required/i.test(child.title)){
                        queue.push({d:child,depth:item.depth+1,outer:item.outer||f,full:item.full&&frameFullscreen(f,true)&&child.fullscreenEnabled!==false});continue;
                    }
                }catch(_){}
                // For opaque frames, accept only large explicitly identified
                // media embeds with fullscreen permission. Never inspect or
                // rewrite a foreign document or guess a media stream URL.
                if(item.depth===0&&allowed&&area>=240*135&&
                    /(?:\b(?:video|player|media|embed)\b|watch|playback)/i.test((f.title||"")+" "+new URL(src,d.baseURI).pathname))
                    frames.push({el:f,area});
            }
        }
        videos.sort((a,b)=>Number(a.el.paused)-Number(b.el.paused)||b.area-a.area);
        frames.sort((a,b)=>b.area-a.area);
        return {video:videos[0],frame:frames[0]};
    }
    function applyMediaFit(el) {
        if(!el?.isConnected||el.ownerDocument!==document||document.fullscreenEnabled===false||
            blockingScope(document)!==document||challenge())return false;
        restoreMediaFit(); unfit();
        const undo=[];
        for(const [key,value] of Object.entries({position:"fixed",left:"0",top:"0",right:"0",bottom:"0",
            width:"100vw",height:"100vh","max-width":"none","max-height":"none",margin:"0",border:"0","box-sizing":"border-box",transform:"none",
            "z-index":"2147483646",background:"black","object-fit":"contain"}))undo.push(override(el,key,value));
        const root=document.documentElement;
        if(root&&effective!==100)undo.push(override(root,"zoom","1"));
        const r=el.getBoundingClientRect();
        if(Math.abs(r.left)>3||Math.abs(r.top)>3||Math.abs(r.width-innerWidth)>4||Math.abs(r.height-innerHeight)>4) {
            for(const restore of undo.reverse())restore();fitWorkspace();return false;
        }
        mediaFit={el,undo};return true;
    }
    async function mediaAction(action) {
        if(typeof action!=="string"||action.length>32||document.hidden||!document.body||challenge()||
            !safeMediaURL(location.href))return "Unavailable";
        if(action==="fullscreen"&&mediaFit){restoreMediaFit();scale();return "ok";}
        if(action==="fullscreen"&&document.fullscreenElement) {
            try{await document.exitFullscreen();return "ok";}catch(_){return "Use the website fullscreen button.";}
        }
        const {video,frame}=findMedia(),v=video?.el;
        if(action==="fullscreen") {
            if(document.fullscreenEnabled===false)return "Fullscreen is not permitted by this page.";
            if(video && !video.full)return "Fullscreen is not permitted by this player.";
            if(v && v.requestFullscreen && v.ownerDocument.fullscreenEnabled!==false) {
                try{await v.requestFullscreen();return "ok";}catch(_){}
            }
            const candidate=video?(video.outer||v):frame?.el;
            if(candidate&&applyMediaFit(candidate))return "Player fitted to the window (not native fullscreen).";
            return "Use the website fullscreen button.";
        }
        if(!v)return "No accessible HTML5 video";
        try{
            if(action==="toggle"||action==="play"){
                if(action==="toggle"&&!v.paused)v.pause();else await v.play();
            }else if(action==="pause")v.pause();
            else if(action==="rewind"||action==="forward"){
                if(!Number.isFinite(v.currentTime))return "Unavailable";
                let next=Math.max(0,v.currentTime+(action==="rewind"?-10:10));
                if(Number.isFinite(v.duration))next=Math.min(next,v.duration);
                else if(v.seekable.length)next=Math.max(v.seekable.start(0),Math.min(next,v.seekable.end(v.seekable.length-1)));
                else return "This media does not expose a seekable position.";
                markSeek(v,next);v.currentTime=next;
            }else if(action==="mute")v.muted=true;
            else if(action==="unmute"){v.muted=false;v.volume=1;}
            else if(action.startsWith("speed:")){
                const rate=Number(action.substring(6));if(!Number.isFinite(rate)||rate<.25||rate>4)return "Unavailable";
                v.playbackRate=rate;
            }else if(action.startsWith("fit:")){
                const fit=action.substring(4);if(!["contain","cover","fill","none","scale-down"].includes(fit))return "Unavailable";
                v.style.objectFit=fit;
            }else if(action==="retry"){
                const p=v.currentTime,resume=!v.paused;
                if(watchPage()&&!challenge()&&v.closest?.("#movie_player")&&!v.closest(".ad-showing")){
                    retryAt(seek?.v===v?seek.target:Number.isFinite(p)?p:0);return "Retrying video";
                }
                v.addEventListener("loadedmetadata",()=>{try{if(v.isConnected&&Number.isFinite(p)){v.currentTime=p;if(resume)v.play().catch(()=>{});}}catch(_){}},{once:true});
                v.load();
            }else if(action==="diagnostic"){
                const q=v.getVideoPlaybackQuality?.()||{};
                return "Resolution: "+v.videoWidth+" × "+v.videoHeight+"\nMuted: "+v.muted+
                    "\nVolume: "+Math.round(v.volume*100)+"%\nDropped frames: "+(q.droppedVideoFrames??"unknown")+
                    "\nReady state: "+v.readyState+"\nMedia error: "+(v.error?v.error.code:"none");
            }else return "Unavailable";
            return "ok";
        }catch(_){return "Media control unavailable";}
    }
    // Bounded playback diagnostics for the top document. No media src,
    // content, error.message, titles, signed stream URLs or history are sent.
    // Source URL is the existing native port's current-document guard only.
    // Cross-origin iframe media remains opaque; don't pierce its sandbox.
    let waitingTimer=0, waitingMedia=null, reportedState="", reportedAt=-Infinity;
    // A series of short stalls never reaches the sustained 12-second alarm.
    // Keep only three local timestamps per element. Ignore initial load and seeking.
    const resumes=new WeakMap();
    let waitAt=0;
    function clearMediaWait() {
        if(waitingTimer)clearTimeout(waitingTimer);
        waitingTimer=0; waitingMedia=null;
    }
    function mediaReport(key,value) {
        if(challenge() || !connected) return;
        const state=key+":"+value, now=performance.now();
        if(state===reportedState && now-reportedAt<5000)return;
        if(now-reportedAt<1000&&state!=="mediaStatus:playing")return;
        reportedState=state; reportedAt=now;
        post({[key]:value,url:location.href});
    }
    const isMedia=el=>typeof HTMLMediaElement!=="undefined"&&el instanceof HTMLMediaElement;
    document.addEventListener("error", event=>{
        const el=event.target;
        if(!event.isTrusted || !isMedia(el))return;
        if(waitingMedia===el)clearMediaWait();
        const code=Number(el.error?.code);
        fatalSeek(el,code);
        mediaReport("mediaError", Number.isInteger(code)&&code>=1&&code<=4?code:0);
    },true);
    function mediaWait(event) {
        const el=event.target;
        if(!event.isTrusted || !isMedia(el)||el.paused||el.ended||el.readyState>=3)return;
        if(waitingTimer&&waitingMedia===el)return;
        clearMediaWait(); waitingMedia=el;
        waitAt=!el.seeking && el.currentTime>0 ? performance.now() : -1;
        waitingTimer=setTimeout(()=>{
            const current=waitingMedia;
            clearMediaWait();
            if(current===el&&!el.paused&&!el.ended&&el.isConnected&&el.readyState<3)
                mediaReport("mediaStatus","waiting");
        },12000);
    }
    for(const event of ["waiting","stalled"])document.addEventListener(event,mediaWait,true);
    for(const name of ["timeupdate","pause","ended","seeking","playing"])document.addEventListener(name,event=>{
        const el=event.target;
        if(!event.isTrusted||!isMedia(el))return;
        if(waitingMedia===el&&(name!=="timeupdate"||el.readyState>=3)){
            const now=performance.now();
            if((name==="playing"||name==="timeupdate") && !el.paused && !el.seeking &&
                    waitAt>=0 && now-waitAt>=650 && el.isConnected){
                const previous=resumes.get(el);
                const times=previous && previous.url===location.href ?
                    previous.times.filter(t=>now-t<60000).slice(-2) : [];
                times.push(now);
                resumes.set(el,{url:location.href,times});
                if(times.length===3)mediaReport("mediaStatus","rebuffered");
            }
            clearMediaWait();
        }
        if(name==="playing"&&/^media(?:Status:waiting|Error:)/.test(reportedState))
            mediaReport("mediaStatus","playing");
    },true);
    document.addEventListener("emptied",event=>{
        if(event.isTrusted&&isMedia(event.target)){
            resumes.delete(event.target);
            if(waitingMedia===event.target)clearMediaWait();
        }
    },true);
    window.addEventListener("pagehide",clearMediaWait);

    document.addEventListener("focusin",() => {
        if (editorSnapshot && editorSnapshot.el!==document.activeElement) forgetEditor();
        releaseScroll(); scrollLatch=null; lastPanel=recentPanels.x=recentPanels.y=null; reportEditor();
    },true);
    document.addEventListener("focusout",() => queueMicrotask(() => {
        if (editorSnapshot && editorSnapshot.el!==document.activeElement) forgetEditor();
        reportEditor();
    }),true);
    document.addEventListener("fullscreenchange",() => { restoreMediaFit(); reset(); scale(); });
    document.addEventListener("visibilitychange",() => { if (document.hidden) {restoreMediaFit(); reset();} });
    for (const type of ["pointerdown","wheel","keydown"]) {
        document.addEventListener(type,reset,{capture:true,passive:true});
    }
    document.addEventListener("keydown",e=>{
        if(e.isTrusted&&e.key==="Escape"&&mediaFit){restoreMediaFit();scale();}
    },true);
    window.addEventListener("resize",()=>{if(mediaFit){restoreMediaFit();scale();}resize();},{passive:true});
    window.addEventListener("pagehide",() => {
        suspended=true; cancelRetry(); acknowledgedURL=null; restoreMediaFit(); reset(); unfit();
    });
    window.addEventListener("pageshow",() => {
        suspended=false;
        // A healthy BFCache port only reannounces. Do not re-open a closed
        // established port or retry after explicit page shutdown.
        if(connected)ready();
    });
    window.addEventListener("hashchange",changed);
    window.addEventListener("popstate",changed);
    window.navigation?.addEventListener("currententrychange",changed);
    document.addEventListener("DOMContentLoaded",()=>{
        fitDirty=true;ready();notice418();
        if(!refused418 && /^(www[.])?clutch[.]ca$/i.test(location.hostname))setTimeout(notice418,3000);
    },{once:true});
    window.addEventListener("load",resize,{once:true});
    document.fonts?.addEventListener?.("loadingdone",resize,{once:true});
    connect();
})();
