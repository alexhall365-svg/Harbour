# Gate 0: get the empty app onto your iPhone

No Mac or cable needed. This is the set-up you did for Quire, and it only has to be done once. You need to be the Account Holder or an Admin of your Apple Developer account.

## 1. Register the bundle ID

`com.alexhall.social` doesn't mention the app's name, so the name can still change. The ID can't be changed once a build has been uploaded.

1. Open [Certificates, Identifiers & Profiles](https://developer.apple.com/account/resources), click **Identifiers**, then **+**.
2. Select **App IDs** and click **Continue**. Check that the type is **App**, then **Continue** again.
3. In **Description**, type `Social app`.
4. Select **Explicit** and enter `com.alexhall.social`.
5. Leave **Capabilities** as they are. Click **Continue**, then **Register**.

If the ID is taken, choose another and change `APP_BUNDLE_ID` in `Config/App.xcconfig` to match.

## 2. Create the app in App Store Connect

1. Open [App Store Connect](https://appstoreconnect.apple.com/apps), click **+**, then **New App**.
2. Choose **iOS**, your language, and the bundle ID from step 1. For **SKU**, type `social-app`.
3. **Name** must be unique on the App Store, so plain "Harbour" may be refused. Anything works for now, such as `Harbour (working title)`. You can change it before release.

## 3. Give GitHub the keys

In this repository, open **Settings > Secrets and variables > Actions**. Use the same values as in Quire. GitHub won't show you Quire's saved secrets, so copy them from where you got them:

| Tab | Name | Where to find it |
| --- | --- | --- |
| Secrets | `ASC_KEY_ID` | App Store Connect > Users and Access > Integrations > App Store Connect API |
| Secrets | `ASC_ISSUER_ID` | The same page |
| Secrets | `ASC_KEY_P8` | The full text of the `.p8` file you downloaded for Quire |
| Variables | `APPLE_TEAM_ID` | Quire's variables, or developer.apple.com/account > Membership details |

Apple lets you download a `.p8` file only once. If you no longer have it, create a new key with **Admin** access and use that key's ID.

**Put the keys only in GitHub's settings, never in a file here or in a chat.** This repository is public.

## 4. Build and install

1. Open **Actions > TestFlight > Run workflow**, or ask Claude to run it.
2. When Apple has processed the build, open the app in App Store Connect, then **TestFlight**. Create an **Internal Testing** group and add yourself.
3. Install it from the TestFlight app on your iPhone.

**Gate 0 is passed** when the iPhone shows "Harbour" and "It runs. Nothing here yet."

## 5. Note your "before" numbers

On the iPhone, open **Settings > Screen Time > See All App & Website Activity** and choose **Week**. Write down the daily average for Instagram and for Snapchat, before deleting either app. Keep the numbers out of this repository.
