# ChainReactApp2023 with AppSuit v26.3.0 Integration on Android

> [!NOTE]
> This repository is cloned from [infinitered/ChainReactApp2023](https://github.com/infinitered/ChainReactApp2023) and configured  using **AppSuit Android Studio Plugin v26.3.0**

> [!IMPORTANT]
> **Expected Behavior (Test Build):** Installing and launching the app from the generated `app-release.aab` will display the splash screen and then crash. This is expected because the `com.google.gms.google-services` and `com.google.firebase.crashlytics` plugins are intentionally commented out in `android/app/build.gradle`, preventing Firebase from initializing at startup. A more detailed explanation of why I am doing this is provided below.

## What Was Changed for This Validation Build

* **Temporary `applicationId` Alignment**
  * `applicationId` is temporarily set to `com.example.myapplication` to match Project Test requirement from HR.
* **Temporary Firebase Plugin Disable**
  * android plugin `com.google.gms.google-services` and `com.google.firebase.crashlytics` are commented out in `android/app/build.gradle` because it need `google-services.json` that is bound to applicationId in the original ChainReactApp2023 owner's Firebase Console, which I do not have access for that, so I need commented out for this Project Test requirement.
* **Git Hygiene (`.gitignore`)**
  * Generated AppSuit outputs (`Android/dump.zip`, `appsuit/suggested_rules.pro`, `appsuit/l8_report_*`, `appsuit/auto_native_config_*`, `dump_config`) and sensitive/local files are excluded from Git.

---

## Step-by-Step Setup & Build Guide

Because several local SDK files, build artifacts, and credentials are intentionally excluded by `.gitignore`, follow these steps after cloning the repository.

### 1. Prerequisites

* **Node.js** (18 LTS recommended) & **Yarn**
* **JDK 11 / 17** and **Android SDK** (configured via `ANDROID_HOME` or `android/local.properties`)
* **Stealien AppSuit v26.3.0** plugin JAR/AAR files
* Valid AppSuit server-build credentials (`APPSUIT_ID` and `APPSUIT_PW`)

### 2. Install JavaScript Dependencies

From the **repo root**:

```bash
yarn install
```

### 3. Restore Ignored AppSuit Files

Create an `appsuit/` directory at the **repo root** (if not already present) and place the AppSuit plugin artifact and rule file inside it:

```text
root/
├── appsuit/
│   ├── AppSuit-AndroidStudio-26.3.0.jar   # Provided by Stealien, ensure the file name is like this
│   └── rule.pro                           # AppSuit ProGuard/R8 rules
├── android/
└── package.json
```

*(In `android/app/build.gradle`, `flatDir`, `rulePath`, and `dumpPath` all point to `../../appsuit`.)*

### 4. Export AppSuit Credentials

Do **not** hardcode credentials in `build.gradle` or commit them to `gradle.properties`. Export them in your terminal session using single quotes (prevents shell expansion of special characters like `!`):

```bash
export APPSUIT_ID='your_appsuit_id'
export APPSUIT_PW='your_appsuit_password'
```

*(Optional check to verify they are set without printing secrets:)*

```bash
env | grep -E '^APPSUIT_' | sed 's/=.*/=<set>/'
```

### 5. Build the Protected Release Bundle (`.aab`)

From the **`android/`** directory:

```bash
cd android
./gradlew :app:bundleRelease --no-daemon
```

### 6. Verify the Protected Output

The AppSuit plugin automatically replaces, signs, and zipaligns the bundle at:

```text
android/app/build/outputs/bundle/release/app-release.aab
```

Confirm that AppSuit injected its native libraries and assets:

```bash
unzip -l app/build/outputs/bundle/release/app-release.aab | grep -iE "appsuit|momo|libAppSuit"
```

Expected output includes:

* `base/lib/<ABI>/libAppSuit.so` (`armeabi-v7a`, `arm64-v8a`, `armeabi`, `x86_64`, `x86`)
* `base/assets/appsuit/momo`
* `base/assets/appsuit/mimi`

---

## Validation Reference

* **AppSuit Cloud Build Process ID:** `72dca434-3e15-4a2e-8366-1c1c1327f328`
* **Cloud Native Module:** `v26.2.3_release(073a07a6)` / Plugin `26.3.0`

## Reverting to the Original App Setup

If deploying for the original `com.chainreactapp` project with a production AppSuit license:

1. Restore `applicationId 'com.chainreactapp'` in `android/app/build.gradle`.
2. Uncomment `com.google.gms.google-services` and `com.google.firebase.crashlytics`.
3. Provide a matching `android/app/google-services.json` and a production release keystore.

