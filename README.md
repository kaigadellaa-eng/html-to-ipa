# HTML to IPA and Camera Lab

A free, phone-friendly web page that wraps a single HTML file or a website ZIP in a small iOS WebView app. The page packages the app in your browser; your website files are not uploaded.

## Use

1. Open the published tool site on your phone.
2. Select an `.html` file or a `.zip` containing `index.html` and the rest of your website.
3. Generate and download the unsigned `.ipa`.
4. Open it in TrollStore or import it into your local signer.

The IPA is unsigned. TrollStore only works on compatible device/iOS combinations; other local signers may require your own signing certificate. This project does not bypass Apple signing or device eligibility.

## Camera Lab

Open [Prism Camera Lab](https://kaigadellaa-eng.github.io/html-to-ipa/) in iPhone Safari, allow camera access, and try the live filters, eye-following effects, grid, horizon guide, timer, flash control, and photo/video capture. It is a standalone web camera page, not a native IPA.

The camera stream and eye tracking are processed on the device. The page downloads MediaPipe's face-landmark model for eye effects, but does not upload camera frames or saved captures. If Pages is not enabled yet, open the repository's Settings → Pages and choose **Deploy from a branch**, `main`, and `/(root)`. No Mac build is needed for Camera Lab.

## Hosting and costs

Camera Lab is static and can be served by free GitHub Pages. The separate HTML-to-IPA builder needs a generic iOS app template built on a standard GitHub-hosted macOS runner; that builder is not live until its workflow completes successfully.

The public template IPA is a generic WebView shell. It contains no user website files. The browser replaces the template site's contents locally before producing the IPA; uploaded website files are never sent to GitHub or jsDelivr.

## Development

The camera page is in `camera-lab/`. The HTML-to-IPA template app is in `ios/`; `.github/workflows/publish.yml` builds that unsigned app on macOS.
