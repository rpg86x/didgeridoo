import AppKit
import WebKit

final class Didgeridoo: NSObject, NSApplicationDelegate, WKNavigationDelegate {
    var window: NSWindow!
    var view: WKWebView!
    let testing = CommandLine.arguments.contains("--test")
    func applicationDidFinishLaunching(_ notification: Notification) {
        let bar = NSMenu()
        func menu(_ title: String, _ actions: [(String, Selector, String)]) {
            let m = NSMenu(title:title)
            let item = NSMenuItem()
            bar.addItem(item)
            item.submenu = m
            for (name, action, key) in actions {
                let button = m.addItem(withTitle:name,action:action,keyEquivalent:key)
                if action == #selector(NSWindow.toggleFullScreen(_:)) { button.keyEquivalentModifierMask = [.control,.command] }
            }
        }
        menu("Didgeridoo", [("About Didgeridoo", #selector(NSApplication.orderFrontStandardAboutPanel(_:)), ""),
             ("Hide Didgeridoo", #selector(NSApplication.hide(_:)), "h"),
             ("Quit Didgeridoo", #selector(NSApplication.terminate(_:)), "q")])
        menu("Edit", [("Copy", #selector(NSText.copy(_:)), "c"), ("Paste", #selector(NSText.paste(_:)), "v"),
                      ("Select All", #selector(NSText.selectAll(_:)), "a")])
        let instruments = NSMenu(title:"Tuning")
        let root = NSMenuItem()
        bar.addItem(root)
        root.submenu = instruments
        for (index,title) in ["B1 · 157 cm","C2 · 148 cm","D2 · 132 cm","E2 · 118 cm","F2 · 110 cm","G2 · 98 cm"].enumerated() {
            let item = instruments.addItem(withTitle:title, action:#selector(choose(_:)), keyEquivalent:String(index+1))
            item.target = self
            item.tag = index
        }
        instruments.addItem(.separator())
        instruments.addItem(withTitle:"Silence",action:#selector(silence),keyEquivalent:"s").target = self
        menu("Window", [("Minimize", #selector(NSWindow.performMiniaturize(_:)), "m"),
             ("Zoom", #selector(NSWindow.performZoom(_:)), ""),
             ("Toggle Full Screen", #selector(NSWindow.toggleFullScreen(_:)), "f"),
             ("Close", #selector(NSWindow.performClose(_:)), "w")])
        NSApp.mainMenu = bar
        let size = NSScreen.main?.visibleFrame.size ?? NSSize(width:1120,height:850)
        window = NSWindow(contentRect:NSRect(x:0,y:0,width:min(1120,size.width-40),height:min(930,size.height-65)),
                          styleMask:[.titled,.closable,.miniaturizable,.resizable], backing:.buffered,defer:false)
        window.minSize = NSSize(width:650,height:520)
        window.isReleasedWhenClosed = false
        window.appearance = NSAppearance(named:.darkAqua)
        window.title = "Didgeridoo"
        window.center()
        window.setFrameAutosaveName("DidgeridooMain")
        let config = WKWebViewConfiguration()
        config.mediaTypesRequiringUserActionForPlayback = []
        if testing { config.websiteDataStore = .nonPersistent() }
        view = WKWebView(frame:window.contentView!.bounds,configuration:config)
        view.navigationDelegate = self
        view.underPageBackgroundColor = .black
        window.contentView = view
        let resources = Bundle.main.resourceURL!
        view.loadFileURL(resources.appendingPathComponent("index.html"),allowingReadAccessTo:resources)
        window.makeKeyAndOrderFront(nil)
        window.makeFirstResponder(view)
        NSApp.activate(ignoringOtherApps:true)
        if testing { DispatchQueue.main.asyncAfter(deadline:.now()+12) { exit(2) } }
    }
    func applicationShouldTerminateAfterLastWindowClosed(_ sender:NSApplication) -> Bool { true }
    func webView(_ webView: WKWebView, decidePolicyFor action: WKNavigationAction,
                 decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        if let url = action.request.url, url.isFileURL { decisionHandler(.allow); return }
        if action.navigationType == .linkActivated, let url = action.request.url,
           url.scheme == "https", url.host == "urbantechmonk.gumroad.com" { NSWorkspace.shared.open(url) }
        decisionHandler(.cancel)
    }
    @objc func choose(_ sender:NSMenuItem) {
        view.evaluateJavaScript("setDidge(\(sender.tag))")
        window.makeFirstResponder(view)
    }
    @objc func silence() { view.evaluateJavaScript("silence()") }
    func webView(_ webView:WKWebView,didFinish navigation:WKNavigation!) {
        guard testing else { return }
        view.callAsyncJavaScript("""
        initAudio();
        comp.disconnect(ctx.destination);
        const mute=ctx.createGain();
        mute.gain.value=0;
        an.connect(mute).connect(ctx.destination);
        await ctx.resume();
        const key=(code,type='keydown')=>document.body.dispatchEvent(new KeyboardEvent(type,{code,bubbles:true}));
        const pause=ms=>new Promise(r=>setTimeout(r,ms));
        function pointer(el,type,x) {
          const rect=el.getBoundingClientRect();
          const clientX=rect.left+rect.width*x,clientY=rect.top+rect.height*.5;
          const target=document.elementFromPoint(clientX,clientY);
          if(!el.contains(target))throw Error('Obstructed '+el.id);
          target.dispatchEvent(new PointerEvent(type,{pointerType:'mouse',pointerId:45,bubbles:true,clientX,clientY}));
        }
        let signals=0;
        for(let i=0;i<6;i++) {
          key('Digit'+(i+1));
          if(idx!==i)throw Error('Tuning');
          pointer(cv,'pointerdown',.2);
          const initial=vow;
          pointer(cv,'pointermove',.8);
          if(!held.size || vow<=initial)throw Error('Drag');
          await pause(225);
          const samples=new Float32Array(an.fftSize);
          an.getFloatTimeDomainData(samples);
          if(samples.some(x=>Math.abs(x)>.0001))signals++;
          pointer(cv,'pointerup',.8);
          if(held.size)throw Error('Release');
        }
        if(signals!==6)throw Error('Audio '+signals);
        for(let i=0;i<5;i++){
          const strip=document.getElementById('strip');
          pointer(strip,'pointerdown',.1+i*.2);
          if(!held.size || Math.round(vow)!==i)throw Error('Vowel '+i);
          pointer(strip,'pointerup',.1+i*.2);
        }
        for(const code of ['Space',...VOW_KEYS]){
          key(code);
          if(!held.has(code))throw Error(code);
          key(code,'keyup');
        }
        for(const [code] of FX){key(code);key(code,'keyup')}
        key('KeyW');
        if(!latch)throw Error('Drone');
        key('KeyR');
        if(!rhythmOn)throw Error('Rhythm');
        key('Escape');
        openSong(SONGS[0].id,'practice');
        if(song.mode!=='practice')throw Error('Practice');
        songListen();
        if(song.mode!=='listen')throw Error('Listen');
        key('Escape');
        if(song.mode!=='idle'||song.timers.length||held.size||latch||rhythmOn)throw Error('Stop');
        return {signals,songs:SONGS.length,effects:FX.length,audio:ctx.state};
        """, arguments:[:],in:nil,in:.page) { result in
            print(result)
            if case .failure = result {exit(1)}
            exit(0)
        }
    }
}
let app = NSApplication.shared
let delegate = Didgeridoo()
app.setActivationPolicy(.regular)
app.delegate = delegate
app.run()
