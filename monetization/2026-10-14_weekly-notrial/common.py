"""Shared helpers: request counter, disk-cached GETs, incremental state."""
import os, sys, json, hashlib, datetime

sys.path.insert(0, "/Users/joaoflores/Documents/GambitStudio/_GambitStudio/scripts/asc")
import api_client as api  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
CACHE = os.path.join(HERE, "cache")
STATE = os.path.join(HERE, "state.json")
os.makedirs(CACHE, exist_ok=True)

APP_ID = "6758321287"
GROUP_ID = "22155895"
OLD_SUB = "6780053806"
NEW_PRODUCT_ID = "com.bemestar.poc.pro.weekly.notrial"
NEW_NAME = "BLW Pro Weekly (no trial)"


def load_state():
    if os.path.exists(STATE):
        return json.load(open(STATE))
    return {"requests": 0}


def save_state(st):
    tmp = STATE + ".tmp"
    json.dump(st, open(tmp, "w"), indent=2, ensure_ascii=False)
    os.replace(tmp, STATE)


def req(st, method, path, body=None):
    st["requests"] = st.get("requests", 0) + 1
    r = api.request(method, path, body)
    save_state(st)
    return r


def ok(r):
    return isinstance(r, dict) and "_error" not in r


def die(r, what):
    raise SystemExit(f"FAIL {what}: status={r.get('_status')} {str(r.get('_error'))[:600]}")


def get(st, path, cache=True):
    key = hashlib.md5(path.encode()).hexdigest()
    fp = os.path.join(CACHE, key + ".json")
    if cache and os.path.exists(fp):
        return json.load(open(fp))
    r = req(st, "GET", path)
    if not ok(r):
        die(r, f"GET {path}")
    if cache:
        json.dump({"_path": path, **r}, open(fp, "w"))
    return r


def paged(st, path, cache=True):
    data, included = [], []
    while path:
        r = get(st, path, cache)
        data += r.get("data", [])
        included += r.get("included", [])
        nxt = r.get("links", {}).get("next")
        path = nxt.replace("https://api.appstoreconnect.apple.com", "") if nxt else None
    return data, included


def current_prices(st, sub_id, cache=True):
    """{territory: (customerPrice, pricePointId)} in effect today (history-aware, #101)."""
    today = datetime.date.today().isoformat()
    data, inc = paged(st, f"/v1/subscriptions/{sub_id}/prices?limit=200"
                          f"&include=subscriptionPricePoint,territory"
                          f"&fields[subscriptionPricePoints]=customerPrice,proceeds", cache)
    pts = {i["id"]: i["attributes"] for i in inc if i["type"] == "subscriptionPricePoints"}
    cur = {}
    for d in data:
        rel = d["relationships"]
        t = (rel.get("territory", {}).get("data") or {}).get("id")
        pp = (rel.get("subscriptionPricePoint", {}).get("data") or {}).get("id")
        start = d["attributes"].get("startDate") or ""
        if not t or start > today:
            continue
        if t not in cur or cur[t][0] <= start:
            cur[t] = (start, (pts.get(pp) or {}).get("customerPrice"), pp)
    return {t: (v[1], v[2]) for t, v in cur.items()}, data
