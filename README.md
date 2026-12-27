# HTML to IPA

A free, phone-friendly web page that wraps a single HTML file or a website ZIP in a small iOS WebView app. The page packages the app in your browser; your website files are not uploaded.

## Use

1. Open the published GitHub Pages site on your phone.
2. Select an `.html` file or a `.zip` containing `index.html` and the rest of your website.
3. Generate and download the unsigned `.ipa`.
4. Open it in TrollStore or import it into your local signer.

The IPA is unsigned. TrollStore only works on compatible device/iOS combinations; other local signers may require your own signing certificate. This project does not bypass Apple signing or device eligibility.

## Hosting and costs

GitHub Pages and standard GitHub-hosted runners for public repositories are used. The macOS build runs when this repository is updated; each generated IPA is packaged locally in the visitor's browser. No paid hosting or per-build cloud service is required.

The public template IPA is a generic WebView shell. It contains no user website files. The browser replaces the template site's contents locally before producing the IPA.

## Development

The template app is in `ios/`. `.github/workflows/publish.yml` builds the unsigned app on macOS and publishes the page and template IPA to GitHub Pages.
