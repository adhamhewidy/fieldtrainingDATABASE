# VoltBit database setup guide

## What is included
- `voltbit_store.sql`: creates the database, four related tables, and the 12 products currently listed in the front-end JavaScript.
- `ERD.md`: relationship diagram and design explanation.

## Install the local database tools (Windows)
1. Download XAMPP from the official Apache Friends website: https://www.apachefriends.org/
2. Run the installer. Select at least **Apache**, **MySQL**, and **phpMyAdmin**.
3. Open the XAMPP Control Panel.
4. Click **Start** beside MySQL. Apache is not needed just to import the SQL, but the PHP team will need it to run the site.
5. Click **Admin** beside MySQL. phpMyAdmin should open in your browser.

## Import the database
1. In phpMyAdmin, select the **Import** tab.
2. Click **Choose File** and select `voltbit_store.sql`.
3. Keep the format as SQL.
4. Click **Import** / **Go** at the bottom.
5. You should see the `voltbit_store` database in the left sidebar.
6. Click it, then check that `categories`, `products`, `orders`, and `order_items` exist.
7. Open `products` and choose **Browse**; you should see the 12 sample products.

## What to send your PHP teammate
Send them the SQL file and ERD. Tell them:
- Database name: `voltbit_store`
- Tables: `categories`, `products`, `orders`, `order_items`
- The database is a proposed guest-checkout design; the current HTML has no checkout contact/address form.
- The PHP code must use prepared statements and must calculate order totals on the server.
- They should tell you if their PHP implementation needs a field/table adjustment before the team merges everything.

## How to add the files to GitHub (without changing the existing front end)
1. Open the repository: https://github.com/sabrymansour101-cpu/project-web-feild-traning
2. Click **Add file** → **Create new file**.
3. In the filename box, enter `database/voltbit_store.sql`.
4. Paste the contents of `voltbit_store.sql` from this pack into the editor.
5. Commit the file with a message such as `Add initial database schema and sample products`.
6. Repeat for `database/ERD.md` and `database/README.md`.
7. Tell your teammate to pull the latest repository changes before integrating.

If you prefer uploading files instead: **Add file** → **Upload files**, then upload the three files while preserving the `database` folder structure.

## Important GitHub collaboration note
You currently have a teammate-owned public repository. Do not overwrite `main.html`, `main.css`, or `main.js`. If you do not have write access, ask the repository owner to add you as a collaborator, or create a branch/fork and submit a pull request. Never share your GitHub password or personal access token.

## Before the discussion
Be able to explain the three relationships, why `order_items` is needed, why old order lines keep their purchase-time price, and why the current UI requires a backend checkout form before real orders can be saved.
