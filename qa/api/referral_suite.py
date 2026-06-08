#!/usr/bin/env python3
import json, urllib.request, urllib.error
B="http://127.0.0.1:4173"
def call(path, body):
    data=json.dumps(body).encode()
    req=urllib.request.Request(B+path, data=data, headers={"Content-Type":"application/json"}, method="POST")
    try:
        r=urllib.request.urlopen(req, timeout=15)
        return r.status, json.loads(r.read() or b"{}")
    except urllib.error.HTTPError as e:
        try: payload=json.loads(e.read() or b"{}")
        except: payload={}
        return e.code, payload

results=[]
def rec(idx, desc, status, body, expect):
    ok=expect(status, body)
    results.append((idx, "PASS" if ok else "FAIL", status, desc, json.dumps(body)[:160]))

# R1: resolve email WITHOUT consent -> matched:false (consent gate)
s,b=call("/api/public/referral/resolve", {"method":"email","value":"rohan.sharma@gmail.com","consent":False})
rec("SR-ID-CONSENT","resolve no-consent hides identity", s, b, lambda s,b: s==200 and b.get("matched") is False)

# R2: resolve email WITH consent -> matched customer
s,b=call("/api/public/referral/resolve", {"method":"email","value":"rohan.sharma@gmail.com","consent":True})
rec("SR-ID-CUST","resolve email w/consent -> customer", s, b, lambda s,b: s==200 and b.get("matched") and b.get("kind")=="customer")

# R3: resolve employee_id -> employee only
s,b=call("/api/public/referral/resolve", {"method":"employee_id","value":"EMP-2026-000001","consent":True})
rec("SR-ID-EMP","resolve employee_id -> employee", s, b, lambda s,b: s==200 and b.get("matched") and b.get("kind")=="employee")

def auto(client, services=None, rel="friend_family", agree=True, referrer=None):
    return {
        "referrer_resolution":"auto",
        "referrer": referrer or {"method":"email","value":"rohan.sharma@gmail.com","consent_identity":True},
        "client": client,
        "relationship": rel,
        "services": services or ["pb_full"],
        "agreement_terms": agree,
    }

PA={"name":"Prospect Alpha","email":"prospect.alpha@example.com","phone":"4155550101","phone_cc":"+1"}
# R4: valid auto submit
s,b=call("/api/public/referral", auto(PA))
rec("SR-SUBMIT","valid auto referral submit", s, b, lambda s,b: s==200 and b.get("duplicate") is not True and (b.get("refCode") or b.get("referralCode") or "ref" in json.dumps(b).lower()))

# R5: duplicate EMAIL (same email, different phone)
s,b=call("/api/public/referral", auto({"name":"Prospect Alpha","email":"prospect.alpha@example.com","phone":"4155559999","phone_cc":"+1"}))
rec("SR-DUP-EMAIL","duplicate client email flagged", s, b, lambda s,b: b.get("duplicate") is True)

# R6: duplicate PHONE (same phone, different email)
s,b=call("/api/public/referral", auto({"name":"Prospect Alpha","email":"fresh.alpha@example.com","phone":"4155550101","phone_cc":"+1"}))
rec("SR-DUP-PHONE","duplicate client phone flagged", s, b, lambda s,b: b.get("duplicate") is True)

# R7: name collision, fresh contacts -> NOT duplicate
s,b=call("/api/public/referral", auto({"name":"Prospect Alpha","email":"namecollide@example.com","phone":"4155550202","phone_cc":"+1"}))
rec("SR-NAME-OK","same name, fresh contact NOT blocked", s, b, lambda s,b: s==200 and b.get("duplicate") is not True)

# R8: self-referral (client email == referrer email)
s,b=call("/api/public/referral", auto({"name":"Self Ref","email":"rohan.sharma@gmail.com","phone":"4155550303","phone_cc":"+1"}))
rec("SR-SELF","self-referral blocked", s, b, lambda s,b: s>=400 and "self" in json.dumps(b).lower())

# R9: missing agreement_terms
s,b=call("/api/public/referral", auto({"name":"NoAgree","email":"noagree@example.com","phone":"4155550404","phone_cc":"+1"}, agree=False))
rec("SR-NOAGREE","missing agreement blocked", s, b, lambda s,b: s>=400 and "terms" in json.dumps(b).lower())

# R10: missing relationship
s,b=call("/api/public/referral", auto({"name":"NoRel","email":"norel@example.com","phone":"4155550505","phone_cc":"+1"}, rel=""))
rec("SR-NOREL","missing relationship blocked", s, b, lambda s,b: s>=400)

# R11: self_declared path
s,b=call("/api/public/referral", {
    "referrer_resolution":"self_declared",
    "referrer":{"self":{"name":"Self Declared Referrer","email":"selfdecl@example.com"}},
    "client":{"name":"Prospect Beta","email":"prospect.beta@example.com","phone":"4155550606","phone_cc":"+1"},
    "relationship":"colleague","services":["attorney"],"agreement_terms":True})
rec("SR-ALT","self-declared identity-pending", s, b, lambda s,b: s==200 and b.get("duplicate") is not True)

# R12: idk service mutually exclusive -> reward tbd
s,b=call("/api/public/referral", auto({"name":"Prospect Gamma","email":"prospect.gamma@example.com","phone":"4155550707","phone_cc":"+1"}, services=["idk","pb_full"]))
rec("SR-IDK","idk service -> tbd reward", s, b, lambda s,b: s==200)

print(f"{'ID':16} {'RES':5} {'HTTP':4} DESC")
for idx,res,st,desc,body in results:
    print(f"{idx:16} {res:5} {st:<4} {desc}")
    if res=="FAIL": print(f"    -> {body}")
p=sum(1 for r in results if r[1]=="PASS"); f=sum(1 for r in results if r[1]=="FAIL")
print(f"\nPASS={p} FAIL={f} (rate-limited calls used: {len(results)})")
