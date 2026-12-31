# Build plan: a free alternative to SocialLite

Prepared 30 December 2026 for Claude Code. Built in the cloud the way Quire is: see [docs/building.md](docs/building.md).
Working name: **Harbour** (branding for now, not final; not checked for clashes).

## 1. Goal

An iPhone app that lets Alex use Instagram and Snapchat without Reels, Spotlight or other endless feeds. Build it to suit him first. It can become a free public rival to SocialLite, and then a broader app for breaking phone habits.

**First success:** Alex uses it as his only Instagram for two weeks, spends less time scrolling, and doesn't want the real app back.

**Later success:** live on the App Store, with 31 March 2027 as the target. Finding users and marketing come after the app is good.

**When a choice is unclear,** pick what works best for Alex, then ask him. Don't add settings or features for imagined users.

### Decided by Alex

| Decision | Choice |
| --- | --- |
| Designed for | Alex first; marketing comes later |
| Edge over SocialLite, once public | Fairer price, and free Snapchat support |
| Price | Completely free |
| First networks | Instagram and Snapchat as a minimum |
| Platform | iPhone first; iPad is fine too |
| Real apps | No app lock. Alex deletes or hides the real Instagram and Snapchat |
| Direction | Grow into a wider self-improvement app |
| Friends' posts and stories | Alex can see all of them, reels friends post included |

### Assumed, so change freely

| Topic | Working assumption |
| --- | --- |
| First screen | DM inbox, with the feed one tap away |
| Feed | Following only, newest first. Shows everything new, then stops at "all caught up". A limit of 10, 20 or 30 posts is optional |
| Friends' reels | Play in the feed one at a time, and never open the endless viewer |
| Strictness | Tightening a rule is instant; loosening it takes 24 hours |
| Posting | Through the websites, within what they allow |
| Minimum iOS | 17.0 |

## 2. What could stop this

The first three affect Alex's own version. The rest only matter for a public launch.

1. **Snapchat on a phone.** Snapchat's website refuses to run on phones. Existing projects get round that by presenting the iPhone as a desktop browser ([example](https://github.com/ChristianRelf/snapchat)). That goes against how Snap offers the site, and could get accounts locked. Phase 1 tests it before anything depends on it.
2. **Drifting back.** With no lock, Alex can reinstall Instagram in seconds. The app has to be good enough that he doesn't want to, so speed and reliable logins matter most.
3. **Sites change.** Hiding rules will break when Instagram or Snapchat update their websites, so keep them easy to repair.
4. **Removal from the App Store.** In 2022 Apple pulled The OG App, an Instagram client without Reels or ads, days after launch, citing unauthorised access to Instagram ([TechCrunch](https://techcrunch.com/2022/09/27/og-app-promises-you-an-ad-free-instagram-feed/amp)). SocialLite and similar apps are live today, so the approach is tolerated, not guaranteed. Load the official websites only. Never call private APIs.
5. **"Just a repackaged website."** Apple's guideline 4.2 rejects these ([guidelines](https://developer.apple.com/app-store/review/guidelines/)). The native habit features in Phase 3 help with this.
6. **Free is not unique.** Nope, FeedOff and StillTabs are already free for Instagram and YouTube ([StillTabs](https://stilltabs.com/compare/)). Feedwise is promising free blocking with Snapchat, "coming soon" ([Feedwise](https://feedwise.app/)).

## 3. Working rules for Claude Code

Copy this section into `CLAUDE.md` in Phase 0.

- Build and run the tests after every change. Never report something as working unless it was built and run.
- Stop at each **Gate** and ask Alex to test on his iPhone. The simulator can't prove login or camera behaviour.
- Never ask for, log, store or read passwords, cookies or message text.
- Injected scripts may hide elements, block routes and count items. They must not click, like, follow, unfollow, message or scrape.
- Match page elements by link, role or label, never by generated class names.
- No third-party SDKs, analytics or user accounts without asking first.
- Don't add Screen Time or Family Controls features. They need Apple's separate approval, and Alex has chosen to leave them out.
- Don't use the names, logos or icons of Instagram, Snapchat or SocialLite in the app's name or icon.
- Don't copy code from a project until its licence has been checked. CloseGram states MIT. CalmGram describes itself as non-commercial, so don't reuse its code.
- Ask before publishing, submitting to Apple, or spending money.

## 4. Architecture

SwiftUI and WebKit, no server beyond one static file.

| Part | Job |
| --- | --- |
| `App` | SwiftUI shell: network switcher, inbox-first home, settings, stats |
| `WebKitHost` | One `WKWebView` per network, each with its own persistent `WKWebsiteDataStore` |
| `RulesEngine` | Loads a rules file per network, then applies hiding and route blocks |
| `HabitEngine` | Allowances, quiet hours, 24-hour cooling-off, weaning schedule |
| `LocalStore` | Settings, counts and history, kept on the phone |

One app target and no extensions at launch.

### Rules files

One JSON file per network, so a new network is mostly new data, not new code.

```json
{
  "network": "instagram",
  "version": 1,
  "home": "https://www.instagram.com/direct/inbox/",
  "hide": [
    { "id": "reels-tab", "selector": "a[href='/reels/']" }
  ],
  "blockRoutes": [
    { "id": "reels-feed", "pattern": "^/reels/?$", "redirect": "/direct/inbox/" }
  ],
  "allowRoutes": ["^/reel/[^/]+/?$"],
  "enabled": true
}
```

The selectors above are illustrative. Confirm each one against the live site.

- These sites change page without a full load, so watch `history.pushState`, `replaceState`, `popstate` and the web view's URL, as well as normal navigation.
- Use a debounced `MutationObserver` for content that loads later.
- Hide first, then reveal, so Reels never flash up on launch.
- Ship rules inside the app, with optional signed updates from a static host. Updates must be **data only**: selectors and URL patterns, never JavaScript. Check App Review guideline 2.5.2 on downloaded code before building this.
- `enabled: false` is an off switch if a network breaks or objects.

## 5. Phases

### Phase 0: Groundwork (start now)

- [ ] Read CloseGram's full source. Report where data goes, any network calls other than to Instagram, and whether to fork it or only learn from it.
- [ ] Create a GitHub repo (public, so its Mac test runs are free), Xcode project, tests and `CLAUDE.md`.
- [ ] Alex: register the bundle ID in Apple's developer portal.
- [ ] Alex: note today's daily averages for Instagram and Snapchat from Settings > Screen Time, so there's a "before" to compare with.

**Gate 0:** the empty app runs on Alex's iPhone, installed through TestFlight.

### Phase 1: Filtered networks

- [ ] Instagram: log in, inbox first, Following feed that ends, stories, profiles, search.
- [ ] Show every new post and story from people Alex follows. Check on the live site that none are missing, and that stories stop after the last person instead of running into ads or suggestions.
- [ ] Hide the endless Reels feed, Explore, suggested posts and ads. A Reel sent in a DM plays once, with no swipe to the next.
- [ ] Snapchat trial: login, chat, sending a snap, stories, camera permission, layout on a small screen, and staying logged in for seven days. Check whether logging in needs the real Snapchat app installed, because that decides whether it can be deleted. Use an account Alex could afford to lose. Don't hold up Phase 2 for this trial.
- [ ] Rules engine with unit tests for selectors, route blocks and allowed routes.

**Gate 1, Snapchat decision:**

- *Works and stays logged in:* keep it.
- *Doesn't:* carry on with Instagram, leave Snapchat in its own app, and ask Alex whether to add YouTube instead.

### Phase 2: Replacing the real apps

- [ ] Alex logs in here first, then deletes the real app or hides it. Give him a short checklist, including saving drafts and knowing his passwords.
- [ ] Explain the trade-off. Deleting is strongest but ends message notifications. Removing it from the Home Screen keeps notifications, but tapping one opens the real app.
- [ ] Optional: a Shortcuts automation that opens this app when the real one is tapped. It needs no approval from Apple.
- [ ] List what the websites can't do, such as view-once photos and Instagram calls.

**Gate 2:** Alex deletes or hides the real apps for three days and notes every time he needed one back.

### Phase 3: Habit layer

Build these one at a time. Keep only the ones Alex still wants after a week.

- [ ] Pause before opening, with "Not now" as the largest button.
- [ ] Weekly allowance that shrinks from a baseline. Use the averages Alex noted in Phase 0, because the app can't read them itself.
- [ ] 24-hour cooling-off on every loosened rule, including after a restart or clock change.
- [ ] Quiet hours with messages only.
- [ ] Weekly review: time trend, times backed out, posts seen. Stored on the phone only.
- [ ] Follow-list tidy: once a month, suggest 10 accounts whose posts Alex usually skips. He taps to mute or unfollow; the app never does it for him.
- [ ] Weekly prompt to contact two people from a list Alex chooses.

The pause is worth prioritising. In a six-week study of 280 people, a short interruption cut app openings by 57%, and a separate experiment found the option to back out mattered most ([paper](https://pmc.ncbi.nlm.nih.gov/articles/PMC9974409)). The study had no control group, and one author created the app it tested.

**Gate 3:** Alex uses it as his only Instagram for two weeks. Compare his scrolling time before and after, then fix whatever annoyed him most.

### Phase 4: More networks

Add the ones Alex actually uses, one at a time. The candidates are YouTube, TikTok, X, Facebook, Reddit and LinkedIn.

A network ships only when login lasts seven days, the endless feed can't be reached by any link, and messages or subscriptions still work. Code is quick; each network is a permanent repair job.

### Phase 5: Public launch (later)

Don't start this until Gate 3 is passed and Alex says go.

- [ ] TestFlight with 30 to 50 people.
- [ ] Setup for new users in under two minutes, with no account.
- [ ] App name and icon cleared of clashes and trademarks.
- [ ] Privacy policy, support page and accurate privacy label.
- [ ] App Review notes: what the app adds beyond the websites, how to test it, and what stays on the phone.
- [ ] "Something's broken" button that opens an email draft with only the network, rules version and page type.
- [ ] Shareable weekly review image, as the main free growth loop.

**Gate 5:** no Reels or Spotlight route found by testers for seven days, then submit.

### Phase 6: The wider app

Choose from these once the app is in daily use:

- Small friend groups that cut down together.
- An app lock, if users ask for one. It needs Apple's Family Controls approval, and developers report waits of [more than two weeks](https://developer.apple.com/forums/thread/809208) to [36 days](https://developer.apple.com/forums/thread/745115).
- A replacement habit offered at the pause screen, such as reading, walking or messaging a friend.

Don't claim to treat addiction in the app or its listing. Say what it does: fewer endless feeds, less time scrolling.

## 6. Keeping it running

- A five-minute manual check of each network after any visible site change, from a written checklist in the repo.
- Don't automate logged-in checks. That risks the test account.
- After launch, measure growth with App Store Connect only, until users agree to more.
- A free app has no income to cover Apple's yearly developer fee. Keep other running costs close to zero.

## 7. Open questions for Alex

1. Which networks besides Instagram and Snapchat do you actually use?
2. When do you slip into scrolling: in bed, on trains, or when bored?
3. What is the name? This can wait until launch.

## 8. First prompt for Claude Code

> Read PLAN.md in full. Do Phase 0 only. Start by reviewing the source of github.com/mahipaljyani/CloseGram and tell me where any data goes, whether anything looks unsafe, and whether you recommend forking it or starting fresh. Then set up the project and CLAUDE.md, and give me exact steps for registering the app in Apple's developer portal. Stop at Gate 0.
