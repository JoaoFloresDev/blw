"""Step 2: find-or-create the no-trial weekly, its availability (175 + new territories, ONE POST,
immutable — LEARNINGS #48) and its localizations (copied from the original)."""
import json
from common import *

st = load_state()
orig = json.load(open("original.json"))
oa = orig["sub"]["attributes"]

# --- subscription (find-or-create by productId, uncached read) ---
d, _ = paged(st, f"/v1/subscriptionGroups/{GROUP_ID}/subscriptions?limit=50", cache=False)
found = [x for x in d if x["attributes"]["productId"] == NEW_PRODUCT_ID]
if found:
    sid = found[0]["id"]
    print("exists:", sid)
else:
    body = {"data": {"type": "subscriptions",
                     "attributes": {"name": NEW_NAME, "productId": NEW_PRODUCT_ID,
                                    "subscriptionPeriod": oa["subscriptionPeriod"],
                                    "familySharable": oa["familySharable"],
                                    "reviewNote": oa["reviewNote"] + " (weekly plan without free trial)"},
                     "relationships": {"group": {"data": {"type": "subscriptionGroups", "id": GROUP_ID}}}}}
    r = req(st, "POST", "/v1/subscriptions", body)
    if not ok(r):
        die(r, "POST subscriptions")
    sid = r["data"]["id"]
    print("created:", sid, r["data"]["attributes"])
st["new_sub_id"] = sid
save_state(st)

# --- availability ---
r = req(st, "GET", f"/v1/subscriptions/{sid}/subscriptionAvailability")
if ok(r) and r.get("data"):
    st["availability_id"] = r["data"]["id"]
    print("availability exists:", r["data"]["id"])
elif r.get("_status") in (404, None) or ok(r):
    terr = orig["territories"]
    assert len(terr) == 175, len(terr)
    body = {"data": {"type": "subscriptionAvailabilities",
                     "attributes": {"availableInNewTerritories": True},
                     "relationships": {
                         "subscription": {"data": {"type": "subscriptions", "id": sid}},
                         "availableTerritories": {"data": [{"type": "territories", "id": t} for t in terr]}}}}
    r = req(st, "POST", "/v1/subscriptionAvailabilities", body)
    if not ok(r):
        die(r, "POST subscriptionAvailabilities")
    st["availability_id"] = r["data"]["id"]
    print("availability created:", r["data"]["id"], r["data"]["attributes"])
else:
    die(r, "GET availability")
save_state(st)

# --- localizations ---
d, _ = paged(st, f"/v1/subscriptions/{sid}/subscriptionLocalizations?limit=50", cache=False)
have = {x["attributes"]["locale"]: x["id"] for x in d}
st.setdefault("localizations", {})
for l in orig["localizations"]:
    assert "trial" not in l["description"].lower() and "prueba" not in l["description"].lower() \
        and "teste" not in l["description"].lower() and "gr" not in l["description"].lower()[:0]
    if l["locale"] in have:
        st["localizations"][l["locale"]] = have[l["locale"]]
        continue
    body = {"data": {"type": "subscriptionLocalizations",
                     "attributes": {"locale": l["locale"], "name": l["name"], "description": l["description"]},
                     "relationships": {"subscription": {"data": {"type": "subscriptions", "id": sid}}}}}
    r = req(st, "POST", "/v1/subscriptionLocalizations", body)
    if not ok(r):
        die(r, f"POST localization {l['locale']}")
    st["localizations"][l["locale"]] = r["data"]["id"]
    print("loc created:", l["locale"], l["name"])
save_state(st)
print("requests:", st["requests"])
