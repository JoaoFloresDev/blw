"""Step 5: final read-back of the new sub + check the existing products did not move."""
import json
from common import *

st = load_state(); sid = st["new_sub_id"]
v = {}
r = get(st, f"/v1/subscriptions/{sid}", cache=False); v["attributes"] = r["data"]["attributes"]
d, _ = paged(st, f"/v1/subscriptions/{sid}/introductoryOffers?limit=200", cache=False); v["intro_offers"] = len(d)
d, _ = paged(st, f"/v1/subscriptionAvailabilities/{st['availability_id']}/availableTerritories?limit=200", cache=False)
v["territories"] = len(d)
v["territories_match_original"] = sorted(x["id"] for x in d) == json.load(open("original.json"))["territories"]
r = get(st, f"/v1/subscriptionAvailabilities/{st['availability_id']}", cache=False)
v["availableInNewTerritories"] = r["data"]["attributes"]["availableInNewTerritories"]
d, _ = paged(st, f"/v1/subscriptions/{sid}/subscriptionLocalizations?limit=50", cache=False)
v["localizations"] = [(x["attributes"]["locale"], x["attributes"]["name"], x["attributes"]["description"], x["attributes"]["state"]) for x in d]
r = get(st, f"/v1/subscriptions/{sid}/appStoreReviewScreenshot", cache=False)
v["review_screenshot"] = (r["data"]["attributes"].get("assetDeliveryState") or {}).get("state")
d, _ = paged(st, f"/v1/subscriptionGroups/{GROUP_ID}/subscriptions?limit=50", cache=False)
v["group"] = [(x["id"], x["attributes"]["productId"], x["attributes"]["groupLevel"], x["attributes"]["state"]) for x in d]
st["final"] = v; save_state(st)
print(json.dumps(v, indent=1, ensure_ascii=False)); print("requests:", st["requests"])
