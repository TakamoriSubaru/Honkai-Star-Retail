# Honkai Star Retail

A full-stack mobile shop for Honkai: Star Rail themed merchandise, built with Flutter and Node.js.

<img src="Screenshot/Screenshot%202026-06-08%20224602.png" alt="App screenshot" width="280">

## Features

- Register, log in, and a simulated Google login
- Browse and search products, buy them and see past purchases
- Stock is checked and updated with each purchase
- Admins can add, edit and delete products and upload images

## Tech stack

Flutter, Node.js, Express 5, MySQL, JWT, bcrypt, Multer

## Technical highlights

- **Safe purchases.** Stock and order are saved in one database transaction, and undone together on failure: [`transactionRoutes.js`](Backend/routes/transactionRoutes.js)
- **Roles.** Middleware checks the token and role before admin actions: [`authMiddleware.js`](Backend/middleware/authMiddleware.js), [`roleMiddleware.js`](Backend/middleware/roleMiddleware.js)

## How to run

1. Create a MySQL database and import `honkai_star_retail_db.sql`.
2. In `Backend`, copy `.env.example` to `.env` and fill in your own values.
3. Run `npm install`, then `node server.js`.
4. In `Frontend`, run `flutter pub get`, then `flutter run` on an Android emulator.

To get an admin account, register in the app and set that user's `role` to `admin` in the `users` table.

## Limitations

This is a course project. The Google login is simulated and does not verify the user, so don't host it publicly.

## Team

Darryl Arief Tananjaya, Jocelyn Tania Harjanto. Mobile Hybrid Lab, BINUS University.
<!-- My contributions: add your parts here -->
