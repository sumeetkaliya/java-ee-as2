# Fashion Store - Java Servlet Web Application

A complete e-commerce web application built with Java Servlets, JSP, and JDBC.

## Features

### Customer Features
- ✅ User Registration with validation
- ✅ User Login/Logout
- ✅ Browse products by category
- ✅ Add products to shopping cart
- ✅ Update/Remove items from cart
- ✅ Checkout and place orders
- ✅ View order summary

### Admin Features
- ✅ Category Management (Add, Delete, View)
- ✅ Product Management (Add, Edit, Delete, View)
- ✅ Stock Report
- ✅ Frequent Visitors Report (>5 visits)

### Technical Features
- ✅ Authentication Filter for protected pages
- ✅ Session tracking with Listener
- ✅ MVC architecture with DAO pattern
- ✅ Responsive UI design
- ✅ Tax calculation (18%)
- ✅ Discount support

## Technology Stack

- **Backend**: Java Servlets, JSP
- **Framework**: Jakarta EE 10
- **Database**: MySQL
- **Build Tool**: Maven
- **Server**: Any Jakarta EE compatible server (GlassFish, Payara, TomEE)

## Database Setup

1. Install MySQL Server
2. Run the SQL script:
```bash
mysql -u root -p < database_schema.sql
```

3. Configure DataSource in your application server:
   - JNDI Name: `jdbc/fashion_store`
   - Database: `fashion_store`
   - Username: `root` (or your MySQL user)
   - Password: (your MySQL password)

### GlassFish/Payara DataSource Configuration

1. Start your server
2. Access Admin Console (usually http://localhost:4848)
3. Navigate to: Resources → JDBC → JDBC Connection Pools
4. Create new pool:
   - Pool Name: `FashionStorePool`
   - Resource Type: `javax.sql.DataSource`
   - Database Driver: `com.mysql.cj.jdbc.Driver`
   - Add properties:
     - URL: `jdbc:mysql://localhost:3306/fashion_store`
     - User: `root`
     - Password: (your password)
5. Navigate to: Resources → JDBC → JDBC Resources
6. Create new resource:
   - JNDI Name: `jdbc/fashion_store`
   - Pool Name: `FashionStorePool`

## Build and Deploy

```bash
# Build the project
mvn clean package

# Deploy the WAR file to your application server
# The WAR file will be in: target/fashion_store_as2-1.0-SNAPSHOT.war
```

## Default Login Credentials

**Admin Account:**
- Login ID: `admin`
- Password: `admin123`

## Project Structure

```
src/main/
├── java/com/fashionstore/
│   ├── controller/      # Servlets
│   │   ├── LoginServlet.java
│   │   ├── RegisterServlet.java
│   │   ├── DashboardServlet.java
│   │   ├── CategoryServlet.java
│   │   ├── ProductServlet.java
│   │   ├── ShopServlet.java
│   │   ├── CartServlet.java
│   │   ├── CheckoutServlet.java
│   │   ├── ReportServlet.java
│   │   └── LogoutServlet.java
│   ├── dao/            # Data Access Objects
│   │   ├── UserDAO.java
│   │   ├── CategoryDAO.java
│   │   ├── ProductDAO.java
│   │   └── OrderDAO.java
│   ├── model/          # POJOs
│   │   ├── User.java
│   │   ├── Category.java
│   │   ├── Product.java
│   │   ├── Order.java
│   │   ├── OrderDetail.java
│   │   └── CartItem.java
│   ├── filter/         # Filters
│   │   └── AuthFilter.java
│   └── listener/       # Listeners
│       └── SessionTrackingListener.java
└── webapp/
    ├── index.html
    └── WEB-INF/
        └── views/
            ├── login.jsp
            ├── register.jsp
            ├── dashboard.jsp
            ├── shop.jsp
            ├── cart.jsp
            ├── checkout.jsp
            ├── order-success.jsp
            └── admin/
                ├── category.jsp
                ├── product.jsp
                └── reports.jsp
```

## Usage Flow

1. **Home Page** → Register/Login
2. **Customer Flow**:
   - Login → Dashboard → Shop → Add to Cart → Checkout → Order Success
3. **Admin Flow**:
   - Login (as admin) → Dashboard → Manage Categories/Products → View Reports

## Reports Available

1. **Stock Report**: Shows all products with stock levels (highlights low stock items)
2. **Frequent Visitors**: Shows users who visited more than 5 times

## Future Enhancements

- Password encryption (bcrypt)
- Forgot password functionality
- Email notifications on birthday
- Product search functionality
- Order history for customers
- Payment gateway integration
- Image upload for products
- CAPTCHA on registration

## Notes

- Session timeout: 30 minutes
- Tax rate: 18%
- Default role for new users: CUSTOMER
- Admin features only accessible to ADMIN role users

## Author

Created for Java Servlets Assignment
