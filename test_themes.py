from pathlib import Path
import json,sys
required = {"luci-theme-maofan","luci-app-maofan","maofan-data","maofan-stun","nlbwmon"}
config = Path(__file__).resolve().with_name("sg350h.config").read_text()
selected = {s[15:-2] for s in config.splitlines() if s.startswith("CONFIG_PACKAGE_") and s.endswith("=y")}
def verify(packages):
    missing = required - packages
    others = {p for p in packages if "vantage" in p or (p.startswith("luci-theme-") and p!="luci-theme-maofan")}
    if missing or others:
        sys.exit(f"Missing {sorted(missing)}, other themes {sorted(others)}")
verify(selected)
if len(sys.argv)>1:
    verify({line.split()[0] for line in Path(sys.argv[1]).read_text().splitlines() if line.strip()})
if len(sys.argv)>2:
    root = Path(sys.argv[2])
    menus = list((root/"usr/share/luci/menu.d").glob("*maofan*.json"))
    if not any(json.loads(p.read_text()).get("admin/dashboard",{}).get("action",{}).get("path")=="maofan/overview" for p in menus):
        sys.exit("Missing Maofan dashboard route")
    for path in ["www/luci-static/resources/view/maofan/overview.js","etc/init.d/maofan-collector","usr/libexec/maofan-stun","www/luci-static/maofan/theme.js"]:
        if not (root/path).is_file():
            sys.exit("Missing "+path)
print("Maofan checks passed")
