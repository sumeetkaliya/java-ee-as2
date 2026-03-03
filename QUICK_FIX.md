# Quick Fix: "No Products Available" Issue

## Problem
Shop page shows "No products available"

## Solution (Choose One)

### Option 1: Run SQL Script (Recommended)
```bash
mysql -u root -p fashion_store < database_schema.sql
```
This creates sample products automatically.

### Option 2: Add Products via Admin Panel

1. **Login as Admin**
   - URL: http://localhost:8080/fashion_store_as2/login
   - Login ID: `admin`
   - Password: `admin123`

2. **Add Categories First**
   - Click "📁 Categories" in dashboard
   - Add category: "Men" (no parent)
   - Add category: "Women" (no parent)

3. **Add Products**
   - Click "📦 Products" in dashboard
   - Fill form:
     ```
     Product Name: White Shirt
     Price: 1299
     Unit: piece
     Discount: 10
     Image URL: (leave empty or use placeholder)
     Category: Men
     Stock: 50
     ```
   - Click "Add Product"

4. **Verify**
   - Click "🛍️ Shop" in top menu
   - Products should now appear

## Admin Panel Access

**Navigation Menu (Top of every admin page):**
```
🏠 Dashboard | 📁 Categories | 📦 Products | 📊 Reports | 🛍️ Shop | 🚪 Logout
```

**From Dashboard:**
- Click any icon card to navigate
- Admin sees 5 options (Shop, Cart, Categories, Products, Reports)
- Regular users see only 2 options (Shop, Cart)

## Verify DataSource

If still not working, check server configuration:

1. Open server admin console (usually http://localhost:4848)
2. Go to: Resources → JDBC → JDBC Resources
3. Verify: `jdbc/fashion_store` exists
4. Test connection (should be successful)

## Check Server Logs

Look for errors in:
- GlassFish: `glassfish/domains/domain1/logs/server.log`
- Look for SQLException or NullPointerException
