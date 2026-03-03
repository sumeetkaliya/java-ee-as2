# Fashion Store - Quick Setup Guide

## How to Access Admin Panel

### Step 1: Login as Admin
1. Go to: `http://localhost:8080/fashion_store_as2/`
2. Click "Login"
3. Use these credentials:
   - **Login ID**: `admin`
   - **Password**: `admin123`

### Step 2: Navigate Admin Features
After login, you'll see the Dashboard with these options:

**For Admin Users:**
- 🛍️ **Shop** - Browse and shop products
- 🛒 **Cart** - View shopping cart
- 📁 **Categories** - Manage product categories
- 📦 **Products** - Add/Edit/Delete products
- 📊 **Reports** - View stock and visitor reports

**Admin Navigation Menu:**
Every admin page has a top navigation bar:
```
🏠 Dashboard | 📁 Categories | 📦 Products | 📊 Reports | 🛍️ Shop | 🚪 Logout
```

## Admin Tasks

### 1. Add Categories First
- Go to: Dashboard → Categories
- Add main categories (e.g., Men, Women, Kids)
- Add subcategories with parent selection

### 2. Add Products
- Go to: Dashboard → Products
- Fill in product details:
  - Product Name
  - Price
  - Unit (piece, pair, etc.)
  - Discount (%)
  - Image URL (optional)
  - Category (select from dropdown)
  - Stock quantity

### 3. View Reports
- Go to: Dashboard → Reports
- **Stock Report**: Shows all products with stock levels
- **Frequent Visitors**: Shows users with >5 visits

## Troubleshooting "No Products Available"

If shop shows "No products available":

1. **Check Database Connection**
   - Verify DataSource is configured: `jdbc/fashion_store`
   - Test connection in server admin console

2. **Add Products via Admin Panel**
   - Login as admin
   - Go to Products page
   - Add at least one product with stock > 0

3. **Run SQL Script**
   ```bash
   mysql -u root -p fashion_store < database_schema.sql
   ```
   This creates sample products automatically

4. **Check Server Logs**
   - Look for SQL errors
   - Check if ProductDAO is being injected properly

## Creating Regular Customer Account

1. Go to home page
2. Click "Register"
3. Fill registration form
4. Login with your credentials
5. Regular users see: Shop, Cart (no admin features)

## Default Data

After running `database_schema.sql`, you get:

**Categories:**
- Men, Women, Kids, Accessories
- Men Shirts, Men Pants, Women Dresses, Women Tops, Kids Wear

**Products:**
- 8 sample products with images and stock

**Users:**
- Admin user (login: admin / password: admin123)

## Common URLs

- Home: `http://localhost:8080/fashion_store_as2/`
- Login: `http://localhost:8080/fashion_store_as2/login`
- Register: `http://localhost:8080/fashion_store_as2/register`
- Dashboard: `http://localhost:8080/fashion_store_as2/dashboard`
- Shop: `http://localhost:8080/fashion_store_as2/shop`
- Admin Categories: `http://localhost:8080/fashion_store_as2/admin/category`
- Admin Products: `http://localhost:8080/fashion_store_as2/admin/product`
- Admin Reports: `http://localhost:8080/fashion_store_as2/admin/reports`

## Tips

1. **Always add categories before products** - Products need a category
2. **Set stock > 0** - Products with 0 stock show "Out of Stock"
3. **Use placeholder images** - Or use real image URLs
4. **Test with regular user** - Create a customer account to test shopping flow
5. **Check session timeout** - Default is 30 minutes

## Need Help?

Check server logs for errors:
- GlassFish: `glassfish/domains/domain1/logs/server.log`
- Payara: `payara/glassfish/domains/domain1/logs/server.log`
