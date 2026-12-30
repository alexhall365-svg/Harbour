# How Harbour is built

The same way as Quire: Claude writes the code in the cloud, GitHub's Macs build and test it, and TestFlight puts it on Alex's devices. No Mac of his own is needed.

1. **Branch:** work happens on a `claude/…` branch, not on `main`.
2. **Test:** every push builds the app and runs the tests. Fix a failure before going on.
3. **Look:** run Screenshots when the interface changes.
4. **Merge** to `main` once CI passes.
5. **Ship:** run TestFlight from `main`. Alex updates the app and tries it, which is how each Gate is checked.

| Workflow | Runs | What it does |
| --- | --- | --- |
| CI | Every push, except documentation-only changes | Builds the app and runs the tests on an iPhone simulator |
| Screenshots | By hand, or when its script changes on a `claude/` branch | iPhone and iPad, light and dark, saved under the run's Artifacts |
| TestFlight | By hand; monthly if the last build is over 60 days old | Signs and uploads a build. Refuses one that lacks changes testers already have |
| TestFlight Crashes | By hand | Prints recent crash reports without tester details |

`project.yml` describes the Xcode project, and XcodeGen generates it for each build. The app's name and bundle ID are in `Config/App.xcconfig`. The TestFlight build number is the workflow's run number.

**Left out of Quire's setup** because Harbour doesn't need them: iCloud, in-app purchases, the Swift Playgrounds package, the website and the stress test. The stress test is worth copying once there is a feed to scroll.

**If a Mac job stays queued,** GitHub has none free. Run it again later.

With a Mac, `scripts/test.sh` and `scripts/screenshots.sh` do the same work locally (`brew install xcodegen` first).
