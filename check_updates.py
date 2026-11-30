import subprocess

print("Checking outdated Python libraries...")
subprocess.run(["python", "-m", "pip", "list", "--outdated"], check=False)
