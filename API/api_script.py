import requests
import json

url = "https://jsonplaceholder.typicode.com/users"

print("================================")
print("       API DATA FETCHER")
print("================================")

response = requests.get(url, timeout=15)

print("Status Code:", response.status_code)

data = response.json()

print("API Connection Successful!")
print("Total Users:", len(data))
print("--------------------------------")

[print("Name:", user["name"], "\nEmail:", user["email"], "\n----------------") for user in data]

open("response.json", "w").write(json.dumps(data, indent=4))

print("Data saved successfully in response.json")
print("================================")
print("       PROGRAM COMPLETED")
print("================================")
