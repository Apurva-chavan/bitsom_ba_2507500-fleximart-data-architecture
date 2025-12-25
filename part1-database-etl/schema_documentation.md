Entity Relationship Description

ENTITY: customers
Purpose: Stores customer demographic and contact information
Attributes:

customer_id (PK): Unique customer identifier

first_name, last_name: Customer name

email: Unique email address

phone: Standardized phone number

city: Customer city

registration_date: Signup date

Relationship:

One customer places many orders (1:M with orders)

ENTITY: products
Purpose: Stores product catalog details
Attributes: product_id (PK), product_name, category, price, stock_quantity

ENTITY: orders
Purpose: Stores order-level transactions
Attributes: order_id (PK), customer_id (FK), order_date, total_amount, status

ENTITY: order_items
Purpose: Line-item level sales data
Attributes: order_item_id (PK), order_id (FK), product_id (FK), quantity, unit_price, subtotal