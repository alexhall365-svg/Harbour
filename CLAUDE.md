# Harbour (working name)

An iPhone app for using Instagram and Snapchat without Reels, Spotlight or other endless feeds. The full plan is in [PLAN.md](PLAN.md). Work on one phase at a time.

**Now:** Phase 0, waiting at Gate 0 (the empty app runs on Alex's iPhone).

**Name:** Harbour is the branding for now, not a final choice. Use it on screen, `MainApp` in code, and keep it out of the bundle ID.

**Devices:** design for iPhone first. It should also work on iPad.

## Commands

- `scripts/test.sh`: generates the Xcode project, then builds and runs all tests on a simulator. Needs a Mac with Xcode and `brew install xcodegen`.
- `xcodegen generate`: run after adding, moving or removing files. `MainApp.xcodeproj` is generated and git-ignored, so change `project.yml` instead.
- The bundle ID is in `Config/App.xcconfig`. The signing team is in `Config/Local.xcconfig`, which is git-ignored.

This repo is public: never commit anything private. GitHub runs the tests on a Mac after every push.

## Working rules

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

## CloseGram

Reviewed in [docs/closegram-review.md](docs/closegram-review.md). This project starts fresh and learns from it. If any of its code is copied, keep its MIT copyright notice with it.
