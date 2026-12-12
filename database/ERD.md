# VoltBit database relationships (learning scaffold)

```mermaid
erDiagram
    CATEGORIES ||--o{ PRODUCTS : contains
    ORDERS ||--|{ ORDER_ITEMS : includes
    PRODUCTS ||--o{ ORDER_ITEMS : appears_in

    CATEGORIES {
        int category_id PK
        varchar category_name UK
    }
    PRODUCTS {
        int product_id PK
        int category_id FK
        varchar product_name
        text description
        decimal price
        varchar emoji
        boolean is_active
    }
    ORDERS {
        bigint order_id PK
        datetime order_date
        varchar customer_name
        varchar customer_email
        varchar customer_phone
        text shipping_address
        enum order_status
        decimal total_amount
    }
    ORDER_ITEMS {
        bigint order_item_id PK
        bigint order_id FK
        int product_id FK
        int quantity
        decimal unit_price
    }
```

## Why these tables exist

- **categories → products:** one category can contain many products; each product belongs to one category.
- **orders → order_items:** one order contains one or more line items.
- **products → order_items:** the same product can appear in many different orders.
- `order_items.unit_price` stores the price at the time of purchase, so a later product-price change does not rewrite old order history.

## Scope and assumptions to confirm with the team

The current front end contains product cards, category filters, a client-side cart, and a simulated checkout. It does not currently collect customer details or implement login. This design therefore does not create a users/customers account table. The order contact/address columns are nullable placeholders until the backend teammate adds a guest-checkout form. If the team decides not to collect shipping/contact details, remove those columns after agreeing with the backend developer.

The current product data has 12 products, four categories, USD prices, names, descriptions, and emoji. Stock quantity and customer accounts are not represented in the existing front end, so they are intentionally not assumed here.

## Normalization notes

- Category names are stored once in `categories`, rather than repeated as free text in every product.
- Products reference categories through `category_id`.
- Order header information is stored once in `orders`.
- Repeating purchased products are stored as separate rows in `order_items`.
- `unit_price` is a historical snapshot for each order line.

## Backend hand-off checklist

1. Load products from `products` joined to `categories`; do not keep the hardcoded JavaScript product array as the permanent source of truth.
2. Add a checkout form if the store is expected to collect guest contact and shipping details.
3. On checkout, validate product IDs and quantities on the server; do not trust browser-submitted prices or totals.
4. Create the order and its line items in one database transaction.
5. Use PHP PDO or MySQLi prepared statements.
6. Implement the required CRUD operations across the application. Agree with the instructor/team which tables need create/read/update/delete screens.
7. Test with sample orders and verify totals.

This is a teaching scaffold, not a claim that the current static website already performs database operations.
