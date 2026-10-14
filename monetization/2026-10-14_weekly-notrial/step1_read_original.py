"""Step 1: snapshot the existing weekly (6780053806) to original.json + review screenshot."""
import json, os, urllib.request
from common import *

st = load_state()
out = {}
r = get(st, f"/v1/subscriptions/{OLD_SUB}?include=group")
out["sub"] = r["data"]
d, _ = paged(st, f"/v1/subscriptionGroups/{GROUP_ID}/subscriptions?limit=50")
out["group_subs"] = [{"id": x["id"], **{k: x["attributes"].get(k) for k in
                      ("productId", "name", "state", "subscriptionPeriod", "groupLevel", "familySharable")}} for x in d]
d, _ = paged(st, f"/v1/subscriptions/{OLD_SUB}/subscriptionLocalizations?limit=50")
out["localizations"] = [{"id": x["id"], **x["attributes"]} for x in d]
r = get(st, f"/v1/subscriptions/{OLD_SUB}/subscriptionAvailability")
out["availability"] = r["data"]
avid = r["data"]["id"]
d, _ = paged(st, f"/v1/subscriptionAvailabilities/{avid}/availableTerritories?limit=200&fields[territories]=currency")
out["territories"] = sorted(x["id"] for x in d)
cur, raw = current_prices(st, OLD_SUB)
out["current_prices"] = {t: v[0] for t, v in sorted(cur.items())}
out["price_rows"] = len(raw)
d, _ = paged(st, f"/v1/subscriptions/{OLD_SUB}/introductoryOffers?limit=200")
out["intro_offers_count"] = len(d)
out["intro_offer_sample"] = d[0]["attributes"] if d else None
r = req(st, "GET", f"/v1/subscriptions/{OLD_SUB}/appStoreReviewScreenshot")
out["review_screenshot"] = r.get("data") if ok(r) else {"_status": r.get("_status"), "_error": r.get("_error")}
json.dump(out, open("original.json", "w"), indent=2, ensure_ascii=False)

shot = out["review_screenshot"]
if shot and "attributes" in shot:
    a = shot["attributes"]
    ia = a.get("imageAsset") or {}
    url = ia.get("templateUrl", "").replace("{w}", str(ia.get("width"))).replace("{h}", str(ia.get("height"))).replace("{f}", "png")
    fn = a.get("fileName") or "review.png"
    if url:
        urllib.request.urlretrieve(url, os.path.join("review_screenshot_" + fn))
    print("screenshot:", fn, a.get("fileSize"), ia.get("width"), ia.get("height"), a.get("sourceFileChecksum"))
print(json.dumps({k: out[k] for k in ("group_subs", "intro_offers_count")}, indent=1))
print("sub attrs:", json.dumps(out["sub"]["attributes"], ensure_ascii=False))
print("locales:", [(l["locale"], l["name"]) for l in out["localizations"]])
print("territories:", len(out["territories"]), "prices:", len(out["current_prices"]), "rows:", out["price_rows"])
print("None prices:", [t for t, p in out["current_prices"].items() if p is None])
print("USA/BRA:", out["current_prices"].get("USA"), out["current_prices"].get("BRA"))
print("requests so far:", st["requests"])
