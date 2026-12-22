#!/usr/bin/env python3
"""Night Shift setup: generates android/ with `flutter create`, then patches it.

Usage:  python setup.py --org com.yourname
Safe to run more than once.
"""
import argparse, os, re, shutil, subprocess, sys

ap = argparse.ArgumentParser()
ap.add_argument("--org", default="com.nightshift", help="reverse-domain prefix for the app ID")
ap.add_argument("--label", default="Night Shift")
args = ap.parse_args()

def run(cmd):
    print("$", " ".join(cmd))
    subprocess.check_call(cmd, shell=(os.name == "nt"))

if shutil.which("flutter") is None:
    sys.exit("flutter not found on PATH. Install Flutter first.")

if not os.path.isdir("android"):
    run(["flutter", "create", "--platforms=android", "--org", args.org,
         "--project-name", "night_shift", "."])
    # flutter create adds a sample test that references a MyApp class we do not have
    sample = os.path.join("test", "widget_test.dart")
    if os.path.exists(sample):
        os.remove(sample)

# ---- AndroidManifest: label + AdMob test app ID ----
mp = os.path.join("android", "app", "src", "main", "AndroidManifest.xml")
m = open(mp, encoding="utf-8").read()
if "com.google.android.gms.ads.APPLICATION_ID" not in m:
    m = re.sub(r'android:label="[^"]*"', f'android:label="{args.label}"', m, count=1)
    meta = ('    <meta-data android:name="com.google.android.gms.ads.APPLICATION_ID"\n'
            '        android:value="ca-app-pub-3940256099942544~3347511713"/>\n')  # TEST ID
    m = m.replace("</application>", meta + "    </application>", 1)
    open(mp, "w", encoding="utf-8").write(m)
    print("patched AndroidManifest.xml")

# ---- Gradle (Kotlin DSL): signing + minSdk 24 ----
gp = os.path.join("android", "app", "build.gradle.kts")
if not os.path.exists(gp):
    print("WARNING: build.gradle.kts not found (Groovy project?). Apply config/build.gradle.kts_snippet.kt by hand,")
    print("and set minSdk to 24.")
else:
    g = open(gp, encoding="utf-8").read()
    if "keystoreProperties" not in g:
        imports = "import java.util.Properties\nimport java.io.FileInputStream\n\n"
        props = (
            "val keystorePropertiesFile = rootProject.file(\"key.properties\")\n"
            "val keystoreProperties = Properties()\n"
            "if (keystorePropertiesFile.exists()) {\n"
            "    keystoreProperties.load(FileInputStream(keystorePropertiesFile))\n"
            "}\n\n")
        signing = (
            "    signingConfigs {\n"
            "        create(\"release\") {\n"
            "            if (keystorePropertiesFile.exists()) {\n"
            "                keyAlias = keystoreProperties[\"keyAlias\"] as String\n"
            "                keyPassword = keystoreProperties[\"keyPassword\"] as String\n"
            "                storeFile = file(keystoreProperties[\"storeFile\"] as String)\n"
            "                storePassword = keystoreProperties[\"storePassword\"] as String\n"
            "            }\n"
            "        }\n"
            "    }\n\n")
        g = imports + g
        g = re.sub(r"^android \{", props + "android {", g, count=1, flags=re.M)
        g = re.sub(r"^(\s*)buildTypes \{", lambda mo: signing + mo.group(0), g, count=1, flags=re.M)
        g = g.replace(
            'signingConfig = signingConfigs.getByName("debug")',
            'signingConfig = if (keystorePropertiesFile.exists()) signingConfigs.getByName("release") else signingConfigs.getByName("debug")')
        g = re.sub(r"minSdk\s*=\s*flutter\.minSdkVersion", "minSdk = 24", g)
        open(gp, "w", encoding="utf-8").write(g)
        print("patched build.gradle.kts")
        if "signingConfigs.getByName(\"release\")" not in g:
            print("WARNING: could not find the release signingConfig line; set it by hand.")

run(["flutter", "pub", "get"])
print("\nDone. Next: flutter test && flutter run")
