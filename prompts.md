# Bill Book project prompt log

## Original project brief

Build a complete, professional, mobile-first billing application for a small retail shop for the BSERC GenAI Internship Week 2, Project 7. The app should maintain shop information and a product list; create bills with quantities, discounts, tax, and two-decimal rounding; generate UPI QR codes with exact payable amounts without claiming payment verification; export and share bill images; retain bills and daily sales; and support offline use and phone installation. Use HTML, CSS, JavaScript, local storage such as IndexedDB, and PWA technology where suitable. Include organized code, a README, sample products and bills, this prompt log, and a project ZIP. Explain setup and phone installation in beginner-friendly language.

## Build authorization

The user subsequently asked: “GIVE ME THE FINAL OUPUT COMPLETI NG ALL THE MILESTONES”. This authorized completing all milestones rather than stopping after the architecture plan.

## Implementation decisions

- Use plain HTML, CSS, and JavaScript with no build step or remote runtime dependencies.
- Use IndexedDB for shop, product, and bill records, with a localStorage fallback for older browser contexts.
- Generate UPI payment QR codes locally in JavaScript. QR creation is explicitly not payment verification.
- Offer two QR modes per bill: a real payment QR that requires the shop's UPI ID, or a visibly marked demo QR that includes the bill number and amount but is not payable.
- Cache the app shell with a service worker for later offline launches. A secure HTTPS origin (or localhost during development) is required for PWA installation.
- Keep sample bills in `sample-data.json` as illustrative records rather than silently adding pretend sales to a shop's live history. Example starter products are added only on the first empty app launch.
