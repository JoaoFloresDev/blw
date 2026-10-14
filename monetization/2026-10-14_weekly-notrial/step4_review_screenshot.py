"""Step 4: upload the original's review screenshot (reserve -> PUT ops -> commit w/ md5)."""
import os, hashlib, time, urllib.request
from common import *

st = load_state(); sid = st["new_sub_id"]
FN = "review_screenshot.png"
data = open(FN, "rb").read()
md5 = hashlib.md5(data).hexdigest()

r = req(st, "GET", f"/v1/subscriptions/{sid}/appStoreReviewScreenshot")
cur = r.get("data") if ok(r) else None
if cur and (cur["attributes"].get("assetDeliveryState") or {}).get("state") == "COMPLETE":
    print("already COMPLETE:", cur["id"]); st["review_screenshot"] = {"id": cur["id"], "state": "COMPLETE"}
    save_state(st); raise SystemExit
if cur:  # half-done reservation: delete and redo
    req(st, "DELETE", f"/v1/subscriptionAppStoreReviewScreenshots/{cur['id']}")

r = req(st, "POST", "/v1/subscriptionAppStoreReviewScreenshots", {"data": {
    "type": "subscriptionAppStoreReviewScreenshots",
    "attributes": {"fileName": FN, "fileSize": len(data)},
    "relationships": {"subscription": {"data": {"type": "subscriptions", "id": sid}}}}})
if not ok(r):
    die(r, "reserve screenshot")
shot_id = r["data"]["id"]
st["review_screenshot"] = {"id": shot_id, "md5": md5}; save_state(st)
for op in r["data"]["attributes"]["uploadOperations"]:
    chunk = data[op["offset"]: op["offset"] + op["length"]]
    rq = urllib.request.Request(op["url"], data=chunk, method=op["method"],
                                headers={h["name"]: h["value"] for h in op.get("requestHeaders", [])})
    urllib.request.urlopen(rq).read()
r = req(st, "PATCH", f"/v1/subscriptionAppStoreReviewScreenshots/{shot_id}", {"data": {
    "type": "subscriptionAppStoreReviewScreenshots", "id": shot_id,
    "attributes": {"uploaded": True, "sourceFileChecksum": md5}}})
if not ok(r):
    die(r, "commit screenshot")
for _ in range(12):
    time.sleep(5)
    r = req(st, "GET", f"/v1/subscriptionAppStoreReviewScreenshots/{shot_id}")
    s = (r.get("data", {}).get("attributes", {}).get("assetDeliveryState") or {}) if ok(r) else {}
    print("state:", s)
    if s.get("state") in ("COMPLETE", "FAILED"):
        break
st["review_screenshot"]["state"] = s.get("state"); save_state(st)
print("requests:", st["requests"])
