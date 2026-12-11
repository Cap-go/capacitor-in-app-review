# @capgo/capacitor-in-app-review

Ask users for an App Store or Google Play rating without leaving your app, with the official in-app review prompts.

<a href="https://capgo.app/?ref=plugin_in_app_review"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-in-app-review" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_in_app_review">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_in_app_review) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-in-app-review` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-in-app-review to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_in_app_review) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_in_app_review)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-in-app-review/main/assets/github-social-preview.png" alt="@capgo/capacitor-in-app-review for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **One call**: `requestReview()` requests the native review prompt.
- **iOS**: uses StoreKit's review request.
- **Android**: uses the Google Play In-App Review API.
- **Store rules apply**: the OS decides when the prompt is actually shown.
- **Platforms**: iOS and Android. On web, `requestReview()` does nothing.

## Why Capacitor In-App Review?

The simplest way to request **native app store reviews** on both iOS and Android:

- **iOS SKStoreReviewController** - Native App Store review dialog
- **Android Play In-App Review API** - Native Google Play review flow
- **No redirects** - Users stay in your app while reviewing
- **Platform compliant** - Follows Apple and Google guidelines automatically

Essential for improving your app's ratings and visibility on the stores.

## Documentation

For complete documentation, visit: https://capgo.app/docs/plugins/in-app-review/

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-in-app-review` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-in-app-review@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-in-app-review` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-in-app-review
npx cap sync
```

## Usage

```typescript
import { CapgoInAppReview } from '@capgo/capacitor-in-app-review';

// Request a review at an appropriate moment in your app
await CapgoInAppReview.requestReview();
```

## Platform Guidelines

Both Apple and Google have strict guidelines about when and how often the review dialog can be shown:

**iOS:**
- The system may or may not show the review dialog based on App Store policy
- You should not call `requestReview()` in response to a button tap
- The system automatically limits the display of the prompt to 3 times within a 365-day period

**Android:**
- Google Play enforces a quota on how often a user can be shown the review dialog
- The API might not show the dialog if the quota has been reached
- The dialog will not be shown in debug builds

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Related & complementary Capgo plugins

- [`@capgo/capacitor-app-update`](https://github.com/Cap-go/capacitor-app-update) ([docs](https://capgo.app/docs/plugins/app-update/)) — Native in-app rating & review prompt (`SKStoreReviewController` / Play In-App Review) without leaving the app. Use instead of deep-linking users out to the store listing via `capacitor-native-market`.
- [`@capgo/capacitor-native-market`](https://github.com/Cap-go/capacitor-native-market) ([docs](https://capgo.app/docs/plugins/native-market/)) — Use `capacitor-in-app-review` to prompt for ratings natively inside the app, or `capacitor-native-market` to deep-link users directly to your store listing/developer page.

<!-- capgo-related-plugins:end -->

## API

<docgen-index>

* [`requestReview()`](#requestreview)
* [`getPluginVersion()`](#getpluginversion)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor In-App Review Plugin interface for prompting users
to submit app store ratings and reviews without leaving the app.

### requestReview()

```typescript
requestReview() => Promise<void>
```

Request an in-app review from the user.

This method triggers the native in-app review dialog provided by the platform.
On iOS, it uses SKStoreReviewController. On Android, it uses the Play In-App Review API.

**Important Notes:**
- The review dialog may not be displayed every time this method is called.
  Both Apple and Google have guidelines that limit how often the prompt can appear.
- There is no guarantee that the user will see the review prompt.
- The method resolves successfully even if the dialog was not shown.
- Do not call this in response to a user action like a button tap.
  Instead, call it at natural points in your app's user flow.

**Since:** 1.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 1.0.0

--------------------

</docgen-api>
