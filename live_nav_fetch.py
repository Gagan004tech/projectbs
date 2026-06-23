import requests
import pandas as pd

schemes = {
    "HDFC Top 100 Direct": 125497,
    "SBI Bluechip": 119551,
    "ICICI Bluechip": 120503,
    "Nippon Large Cap": 118632,
    "Axis Bluechip": 119092,
    "Kotak Bluechip": 120841
}

for name, code in schemes.items():
    url = f"https://api.mfapi.in/mf/{code}"
    r = requests.get(url)
    data = r.json()
    df = pd.DataFrame(data['data'])
    df.to_csv(f"data/raw/{name.replace(' ', '_')}_nav.csv", index=False)
    print(f"Saved NAV for {name}")
