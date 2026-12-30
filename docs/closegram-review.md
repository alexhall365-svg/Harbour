# CloseGram source review

Reviewed 30 December 2026: [mahipaljyani/CloseGram](https://github.com/mahipaljyani/CloseGram) 1.3 (11), commit `84888ed1a2f1675dfb807dcbcb2d849265aa5eb0`.

This was done by reading the source. The app was not built or run, and its network traffic was not captured.

## Verdict

**Start fresh and learn from it.** It is honest, well-made and has no sign of anything malicious. But it breaks four of our working rules, and its design is the opposite of the rules files in our plan. Forking would mean removing or rewriting its largest parts.

## Where data goes

| Data | Where it goes |
| --- | --- |
| Password and messages | Typed into Instagram's own page, so straight to Instagram. CloseGram's code doesn't read them |
| Login session | The app's own web storage on the phone |
| Settings, time used, stats, your profile address | The app's settings storage on the phone |
| IDs of up to 3,000 posts you've seen (only if that option is on) | Instagram's own `localStorage`, on the phone |

**Network calls.** The app makes none of its own: no server, analytics or third-party packages. It only loads `www.instagram.com` in a web view. That page can then contact Meta as it would in Safari. Pages on Meta's domains (`facebook.com`, `meta.com`, `fbcdn.net`, `cdninstagram.com`, `fbsbx.com`) stay in the app, and other links open in Safari.

## Things to know

None of these sends your data to the developer.

1. **It drives Instagram's page.** It calls Instagram's internal "next page" function to load the feed early, up to 20 pages without a touch (`InjectedScript.swift`, `feedComponent` and `loadAhead`). It also presses the speaker button and clicks links by script. Automated loading may look like a bot to Instagram, which is a possible risk to the account.
2. **It reads cookies.** It checks that a `sessionid` cookie exists and holds the numeric account ID in memory (`WebModel.swift`, `readSession`). It doesn't store or send either.
3. **It writes page addresses to the iPhone's system log**, in release builds too. These can include usernames and chat IDs, but not message text (`TabPage.swift`, the `log` case).
4. **The seen-posts list is readable by Instagram**, because it is kept in Instagram's own web storage. The privacy policy says it never leaves the phone. CloseGram doesn't send it, but can't stop Instagram's page from reading it.
5. **Debug builds run any JavaScript placed in the app's Documents folder** (`WebModel.swift`, `startDebugEval`). It is left out of release builds, but `install.sh` installs a debug build.
6. **The script shares the page's own JavaScript world**, so Instagram's code can see it and send messages to the app. Those messages can only change things like the unread badge, stats and which tab is showing.

## Against our rules

| Our rule | CloseGram |
| --- | --- |
| Scripts must not click | Clicks links and the speaker button |
| Never read cookies | Reads them to detect login |
| Never match generated class names | Mostly follows this, with one exception (`._a9_9`) |
| No Screen Time or Family Controls | Built in, with an extension and entitlements |
| Rules as data, one file per network | About 1,100 lines of JavaScript, only for Instagram |
| Loosening a rule takes 24 hours | Every switch is instant |

## What to learn from it

These are the author's findings. Check each on the live site in Phase 1.

- **Following feed:** `/?variant=following` opens it, newest first.
- **Hiding posts:** don't use `display: none` on a feed post. Instagram measures posts, and the feed sticks. Shrink them to 0 or 1px instead.
- **Timing:** hide inside the `MutationObserver` callback, before the screen is drawn. The plan asks for a debounced observer. Debouncing the hiding itself would let Reels flash up, so debounce only the slower checks.
- **Shared Reels:** `/reel/<id>/` now opens the endless viewer, so allowing that address isn't enough to show one Reel. `/p/<id>/` shows the post alone. The plan's `allowRoutes` example needs to account for this.
- **Spotting ads and suggestions:** by ad links, the "Ad" or "Sponsored" label, "Suggested for you", and a Follow button in the post. The text matches work in English only.
- **Crash to avoid:** creating the web view before the app has finished launching crashed on the first swipe.
- **Testing:** its fake Instagram page lets scripts be tested without a login. That suits our rule against automating logged-in checks.

## Licence

MIT, confirmed in its `LICENSE` file. Code can be reused if the copyright notice is kept. None of its code is in this project so far.
