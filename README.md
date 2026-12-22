# Bill Book

A simple billing app for a small shop. It runs in a modern browser, stores shop records on the device, and can be installed as a Progressive Web App (PWA).

## What it can do

- Save shop details, UPI ID, currency, and default tax rate.
- Add, search, edit, and delete products.
- Create bills with quantities, unit prices, discount, and tax.
- Round amounts to two decimal places and keep old bills in history.
- Show daily totals and search bills by date, number, or customer.
- Create a local UPI QR with the precise bill amount.
- Choose between a payment QR using your own UPI ID or a clearly labeled demo QR that needs no UPI ID and cannot accept payment. A phone camera can scan the demo code and show its readable bill number and amount text.
- Download a bill as an image, print it, or share it using the device share menu when supported.
- Keep the app shell available offline after its first successful load.
- Export a JSON backup of the shop profile, products, and bills.

The UPI QR only creates a payment request. It does not take a payment or verify that payment was received. Always check your UPI app or bank separately.

## Run on Windows

1. In File Explorer, right-click `Bill-Book-Complete.zip` and choose **Extract All…**. The app cannot run while its files are still inside the ZIP archive.
2. Open the extracted folder.
3. Double-click `start-bill-book.bat`. It opens the app at `http://localhost:8000`.
4. Keep the server window open while using the app. Close it when finished.

The launcher needs Python 3. If Python is not installed, install it from python.org and select **Add Python to PATH** during setup. You can also open PowerShell in the extracted folder and run `python -m http.server 8000`, then browse to `http://localhost:8000`.

Browsers restrict service workers and PWA installation if you open `index.html` directly with `file://`; localhost is required for those features.
## Install on a phone

For a real phone install, publish this folder to any static web host that serves HTTPS. No backend or database server is needed. Then:

- **Android:** open the HTTPS address in Chrome, use the browser menu, and choose **Install app** or **Add to Home screen**.
- **iPhone:** open the HTTPS address in Safari, tap **Share**, then **Add to Home Screen**.

Open the app once while online so the service worker can cache the app files. Later visits can load the app shell offline. To test on a phone before publishing, use a trusted HTTPS static host; a plain local-network HTTP address generally cannot install a PWA. Hosting steps depend on the provider you choose.

## Using the app

1. Open **Shop Profile** and enter your shop name, contact details, UPI ID, currency, and default tax rate. Save.
2. Go to **Products**. Four example products are added only when the app is completely empty. Edit them or add your own.
3. Select **New Bill**, choose products, and enter quantities. Set the bill discount and tax rate.
4. Check the subtotal, discount, tax, and payable amount, then choose **Save bill & create QR**.
5. The bill is saved in this browser and appears in **Bill History**. Download, print, or share its image from the preview.
6. Use **Export backup** in Bill History to download a JSON copy of your records.

Bill records belong to the current browser profile on the current device. Clearing browser site data can remove them; export backups regularly. A backup can be used for safekeeping, but this starter version does not yet have a restore/import screen.

## Files

- `index.html` — app screens and responsive design.
- `js/app.js` — navigation, storage, history, and sharing.
- `start-bill-book.bat` — Windows launcher for the local web server.
- `js/calculations.js` — quantity, discount, tax, and rounding rules.
- `js/payments.js` — UPI payment link builder.
- `js/qr.js` — offline QR code encoder, with no external service.
- `manifest.json` and `service-worker.js` — install and offline app-shell support.
- `assets/` — scalable app icon and 192 px / 512 px install icons.
- `sample-data.json` — sample profile, products, and old sample bills for reference; it is not loaded into live data.
- `demo-qr.svg` — large scannable example that displays a sample bill number and `INR 123.45` as text. It is not a UPI payment QR.
- `prompts.md` — original brief, implementation authorization, and design decisions.
- `tests/calculations.test.js` — small calculation and UPI amount checks using Node's built-in test assertions.

## Run the calculation checks

If Node.js is installed, open PowerShell in this folder and run `node tests/calculations.test.js`. This checks five bill calculation examples, the real UPI amount parameter, and demo QR generation without an ID. The app itself needs no Node.js to run.

## Privacy and limitations

- Data is saved locally in the browser. This version does not sync data between devices.
- The browser's storage quota and private browsing behavior vary. A persistent browser profile is recommended.
- The app does not verify payment, issue a tax invoice certificate, or connect to a payment provider.
- Bill image sharing uses the device share feature when available; otherwise download the image and attach it in WhatsApp yourself.
- There is no cloud sync or backup restore/import screen in this first standalone release.

TRY SMART KHATA HERE : 

https://avini-pixel.github.io/SmartKHATA/

SmartKHATA - a simple digital billing solution designed to make bill managanement easier 


