"""Step 3: give the new sub the SAME current customer price as the original, per territory.

The price point id is base64 {"s":<sub>,"t":<territory>,"p":<tier>} and the tier is global
(LEARNINGS #101), so the new sub's point = the original's current point with s swapped
(validated against /pricePoints?filter[territory]=BRA before use). The oracle is the
read-back diff at the end, not the construction."""
import json, base64, threading
from concurrent.futures import ThreadPoolExecutor
from common import *

st = load_state(); sid = st["new_sub_id"]
lock = threading.Lock()


def b64(o):
    return base64.urlsafe_b64encode(json.dumps(o, separators=(",", ":")).encode()).decode().rstrip("=")


def unb64(s):
    return json.loads(base64.urlsafe_b64decode(s + "=" * (-len(s) % 4)))


orig_cur, _ = current_prices(st, OLD_SUB)               # cached snapshot from step 1
new_cur, _ = current_prices(st, sid, cache=False)
todo = [t for t in sorted(orig_cur) if t not in new_cur]
print(f"original priced: {len(orig_cur)} | new already priced: {len(new_cur)} | todo: {len(todo)}")


def post(t):
    tier = unb64(orig_cur[t][1])["p"]
    pid = b64({"s": sid, "t": t, "p": tier})
    body = {"data": {"type": "subscriptionPrices",
                     "attributes": {"preserveCurrentPrice": False},
                     "relationships": {
                         "subscription": {"data": {"type": "subscriptions", "id": sid}},
                         "subscriptionPricePoint": {"data": {"type": "subscriptionPricePoints", "id": pid}}}}}
    r = api.request("POST", "/v1/subscriptionPrices", body)
    with lock:
        st["requests"] += 1
    return t, r


fails = {}
with ThreadPoolExecutor(max_workers=6) as ex:
    for t, r in ex.map(post, todo):
        if not ok(r):
            fails[t] = f"{r.get('_status')} {str(r.get('_error'))[:200]}"
save_state(st)
print("POST ok:", len(todo) - len(fails), "fail:", len(fails))
for t, e in list(fails.items())[:10]:
    print(" ", t, e)

# --- verify: read back everything, diff vs original ---
new_cur, _ = current_prices(st, sid, cache=False)
diff = {"equal": [], "different": {}, "missing": []}
for t, (p, _) in sorted(orig_cur.items()):
    if t not in new_cur:
        diff["missing"].append(t)
    elif new_cur[t][0] == p:
        diff["equal"].append(t)
    else:
        diff["different"][t] = {"original": p, "new": new_cur[t][0]}
extra = sorted(set(new_cur) - set(orig_cur))
json.dump({"original": {t: v[0] for t, v in orig_cur.items()},
           "new": {t: v[0] for t, v in new_cur.items()},
           "equal_count": len(diff["equal"]), "different": diff["different"],
           "missing": diff["missing"], "extra_territories": extra},
          open("price_diff.json", "w"), indent=1)
st["price_diff"] = {"equal": len(diff["equal"]), "different": len(diff["different"]),
                    "missing": len(diff["missing"]), "extra": len(extra)}
save_state(st)
print("DIFF:", st["price_diff"], "requests:", st["requests"])
