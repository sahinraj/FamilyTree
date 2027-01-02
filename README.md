# FamilyTree SwiftUI demo

An iPhone and iPad app scaffold for a vertical, expandable family tree, using synthetic sample people. The previous default branch was a documentation placeholder. This PR adds the buildable demo.

This is separate from [FamilyRoots](https://github.com/sahinraj/FamilyRoots). The Sign Up and Log In buttons both open the sample tree; authentication, persistence and cloud sync are not implemented.

## Build and run

Open `FamilyRoots.xcodeproj` in Xcode 16 or later, choose the `FamilyRoots` scheme and an iOS 17 or later simulator, then Run. No development team is needed for simulator builds. Device builds require your own signing team.

```sh
xcodebuild -project FamilyRoots.xcodeproj -scheme FamilyRoots \
  -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO build
```

Expand and collapse family nodes after opening the sample tree. The project contains its asset catalog in `FamilyRoots/Assets.xcassets`. The demo does not yet include a production app icon or App Store configuration.

Run `bash Tests/run-ui-tests.sh` for the simulator UI regressions. It creates and
deletes its own simulator and checks that leaf cards are read-only, subtrees can
expand/collapse, and a collapsed root stays collapsed after backgrounding. The
same tests run in CI. Set `UI_TEST_RESULTS` to an absolute `.xcresult` path to
retain results; otherwise temporary build and result files are removed.

## Structure

- `FamilyRoots/Models/` — sample family member values
- `FamilyRoots/Views/` — splash, home and recursive tree views
- `FamilyRoots/Utils/` — color helpers
- `FamilyRoots/Assets.xcassets/` — demo assets

Use `sahin/<feature-name>` for branches.
