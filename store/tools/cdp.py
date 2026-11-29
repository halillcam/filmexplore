"""Minimal CDP driver for headless Chrome. Usage: cdp.py <cmd> [args...]
Commands are chained: cdp.py goto URL wait 3 click 100 200 shot home
"""
import base64, json, sys, time, urllib.request, os
import websocket

PORT = 9333
W, H, DPR = 400, 866, 2.7
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "shots")

targets = json.load(urllib.request.urlopen(f"http://127.0.0.1:{PORT}/json"))
page = next(t for t in targets if t["type"] == "page")
ws = websocket.create_connection(page["webSocketDebuggerUrl"], timeout=60)
_id = 0

def call(method, **params):
    global _id
    _id += 1
    ws.send(json.dumps({"id": _id, "method": method, "params": params}))
    while True:
        msg = json.loads(ws.recv())
        if msg.get("id") == _id:
            if "error" in msg:
                raise RuntimeError(msg["error"])
            return msg.get("result", {})

call("Emulation.setDeviceMetricsOverride", width=W, height=H, deviceScaleFactor=DPR, mobile=True)
call("Emulation.setTouchEmulationEnabled", enabled=False)
# Flutter platformu user agent'tan seçer; Android görünümü (kaydırma çubuğu yok) için.
call("Emulation.setUserAgentOverride",
     userAgent="Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 "
               "(KHTML, like Gecko) Chrome/130.0.0.0 Mobile Safari/537.36",
     platform="Android")

def mouse(kind, x, y, **kw):
    call("Input.dispatchMouseEvent", type=kind, x=x, y=y, button="left", clickCount=1, **kw)

args = sys.argv[1:]
i = 0
while i < len(args):
    cmd = args[i]; i += 1
    if cmd == "goto":
        call("Page.navigate", url=args[i]); i += 1
    elif cmd == "eval":
        r = call("Runtime.evaluate", expression=args[i], awaitPromise=True, returnByValue=True); i += 1
        print("eval:", r.get("result", {}).get("value"))
    elif cmd == "seed":
        data = json.load(open(args[i], encoding="utf-8")); i += 1
        js = "localStorage.clear();" + "".join(
            f"localStorage.setItem({json.dumps(k)}, {json.dumps(v)});" for k, v in data.items())
        call("Runtime.evaluate", expression=js)
    elif cmd == "listen":  # listen SECONDS: reload and print console/exception events
        secs = float(args[i]); i += 1
        call("Runtime.enable"); call("Log.enable")
        call("Page.reload", ignoreCache=True)
        end = time.time() + secs
        ws.settimeout(1)
        while time.time() < end:
            try:
                m = json.loads(ws.recv())
            except Exception:
                continue
            meth = m.get("method", "")
            if meth == "Runtime.consoleAPICalled":
                print("console:", [a.get("value", a.get("description")) for a in m["params"]["args"]][:3])
            elif meth == "Runtime.exceptionThrown":
                d = m["params"]["exceptionDetails"]
                print("EXC:", d.get("exception", {}).get("description", d.get("text"))[:500])
            elif meth == "Log.entryAdded":
                e = m["params"]["entry"]; print("log:", e["level"], e["text"][:300], e.get("url", ""))
        ws.settimeout(60)
    elif cmd == "wait":
        time.sleep(float(args[i])); i += 1
    elif cmd == "click":
        x, y = float(args[i]), float(args[i + 1]); i += 2
        mouse("mouseMoved", x, y); mouse("mousePressed", x, y); time.sleep(0.05); mouse("mouseReleased", x, y)
    elif cmd == "drag":  # drag x y dy  (vertical drag to scroll)
        x, y, dy = float(args[i]), float(args[i + 1]), float(args[i + 2]); i += 3
        mouse("mouseMoved", x, y); mouse("mousePressed", x, y)
        steps = 12
        for s in range(1, steps + 1):
            mouse("mouseMoved", x, y + dy * s / steps, buttons=1); time.sleep(0.016)
        mouse("mouseReleased", x, y + dy)
    elif cmd == "wheel":  # wheel x y dy
        x, y, dy = float(args[i]), float(args[i + 1]), float(args[i + 2]); i += 3
        call("Input.dispatchMouseEvent", type="mouseWheel", x=x, y=y, deltaX=0, deltaY=dy)
    elif cmd == "type":
        call("Input.insertText", text=args[i]); i += 1
    elif cmd == "shot":
        name = args[i]; i += 1
        mouse("mouseMoved", W - 1, 1)  # hover vurgusu görüntüye girmesin
        time.sleep(0.4)
        data = call("Page.captureScreenshot", format="png", captureBeyondViewport=False)["data"]
        path = os.path.join(OUT, name + ".png")
        open(path, "wb").write(base64.b64decode(data))
        print("saved", path)
    else:
        raise SystemExit("unknown command " + cmd)
ws.close()
