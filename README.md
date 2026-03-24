# ShopHub Marketplace - Modern E-Commerce Platform

Hey there! Welcome to ShopHub, a fully functional e-commerce web application built with Spring Boot. This project features a beautiful modern UI with glassmorphism effects, smooth animations, and a professional design that'll make your portfolio stand out.

## What's This Project About?

ShopHub is a complete online shopping platform where users can browse products, add items to their cart, and manage their profiles. Administrators get a powerful dashboard to manage products, categories, and view customer information. Think of it as a mini Amazon, but with a much cooler purple gradient theme!

## Cool Features

### For Shoppers
- **Browse Products** - Check out all available products with beautiful card layouts
- **Shopping Cart** - Add products to your cart and manage them easily
- **User Accounts** - Register, login, and manage your profile
- **Modern UI** - Enjoy a sleek, responsive design that works on any device

### For Admins
- **Dashboard** - Get a bird's eye view of your store
- **Product Management** - Add, edit, or remove products with ease
- **Category Management** - Organize products into categories
- **Customer Overview** - See all registered users and their information

## What Makes It Special?

I've completely redesigned the UI to be modern and unique:
- **Glassmorphism Design** - That trendy frosted glass effect everyone loves
- **Smooth Animations** - Everything fades in and slides smoothly
- **Custom Branding** - "ShopHub" with a professional purple gradient theme
- **Responsive Layout** - Looks great on phones, tablets, and desktops
- **Icon-Based Navigation** - Using Font Awesome 6.4.0 for crisp icons

## Getting Started

### What You'll Need
- Java 11 or higher
- MySQL 8.0 or higher
- Maven 3.6+
- Your favorite IDE (IntelliJ IDEA recommended, but Eclipse works too)

### Quick Setup

**Step 1: Get the Database Ready**

First, make sure MySQL is running. Then open your MySQL client and run:

```sql
mysql -u root -p < basedata.sql
```

This creates the database and adds some sample data (including test users).

**Step 2: Configure the Connection**

Open `src/main/resources/application.properties` and update your database password:

```properties
spring.datasource.password=YOUR_MYSQL_PASSWORD
```

That's it! The rest is already configured.

**Step 3: Fix IntelliJ Working Directory (Important!)**

If you're using IntelliJ IDEA, you need to do this or the pages won't load:

1. Click "Edit Configurations..." in the top right
2. Select `JtSpringProjectApplication`
3. Find "Working directory" (click "Modify Options" if you don't see it)
4. Change it to `$MODULE_WORKING_DIR$`
5. Click "Apply" and "OK"

**Step 4: Run It!**

```bash
cd JtProject
mvn spring-boot:run
```

Wait for the startup message, then open your browser to `http://localhost:8080/`

## Test It Out

I've included some test accounts so you can try everything:

**Regular User:**
- Username: `lisa`
- Password: `765`

**Administrator:**
- Username: `admin`
- Password: `123`

Try logging in as both to see the different experiences!

## How It Works

The project follows the MVC (Model-View-Controller) pattern:

**Controllers** handle the web requests and decide what to show. For example, when you visit `/login`, the controller returns the login page.

**Models** represent the data - things like Users, Products, and Categories. These are stored in the MySQL database.

**Views** are the JSP pages that create the actual web pages you see. They're in `src/main/webapp/views/`.

**Services** contain the business logic and talk to the database through DAO (Data Access Object) classes.

## Project Structure

```
JtProject/
├── src/main/
│   ├── java/              # All the Java code
│   │   └── com/jtspringproject/JtSpringProject/
│   │       ├── controller/    # Handles web requests
│   │       ├── models/        # Database entities
│   │       ├── services/      # Business logic
│   │       ├── dao/           # Database operations
│   │       └── configuration/ # Security & Hibernate setup
│   ├── resources/
│   │   └── application.properties  # Configuration file
│   └── webapp/views/      # JSP pages (the UI)
├── basedata.sql           # Database setup script
└── pom.xml               # Maven dependencies
```

## Available Pages

**Public Pages:**
- `/` - Homepage with all products
- `/login` - User login
- `/register` - Create new account

**User Pages (need to be logged in):**
- `/cartproduct` - Your shopping cart
- `/profileDisplay` - Manage your profile
- `/products/addtocart?productid=X` - Add item to cart

**Admin Pages (admin only):**
- `/admin/login` - Admin login
- `/admin/` - Admin dashboard
- `/admin/products` - Manage products
- `/admin/categories` - Manage categories
- `/admin/customers` - View customers

## Tech Stack

Here's what powers ShopHub:

- **Backend:** Spring Boot 2.6.4
- **Database:** MySQL 8.0 with Hibernate ORM
- **Security:** Spring Security (handles login/logout)
- **Frontend:** JSP with Bootstrap 5.3.0
- **Icons:** Font Awesome 6.4.0
- **Fonts:** Poppins from Google Fonts
- **Build Tool:** Maven

## Common Issues & Solutions

**Problem:** Can't connect to database
- **Fix:** Check if MySQL is running and your password in `application.properties` is correct

**Problem:** Pages show 404 errors
- **Fix:** Make sure you set the working directory to `$MODULE_WORKING_DIR$` in IntelliJ

**Problem:** "Product is not mapped" error
- **Fix:** This is already fixed! The HQL queries now use the correct entity names

**Problem:** Can't add same product to cart twice
- **Fix:** This is by design! The system prevents duplicate items in your cart

## What's Different About This Version?

I've made some major improvements:

✅ **Complete UI Overhaul** - Modern glassmorphism design throughout
✅ **Fixed Authentication** - Login/logout works perfectly for both users and admins
✅ **Working Cart** - Add, view, and remove items without errors
✅ **Database Alignment** - All entities match the actual database schema
✅ **Better Security** - Proper role-based access control
✅ **Responsive Design** - Works beautifully on all screen sizes
✅ **Professional Branding** - Unique "ShopHub" identity

## Want to Customize It?

Feel free to make it your own! Here are some ideas:

- Change the color scheme in the JSP files (look for the gradient values)
- Add more product fields like ratings or reviews
- Implement a checkout system
- Add product search functionality
- Create an order history page

## Need Help?

Check out these documentation files I've included:

- `QUICKSTART.md` - Get running in 5 minutes
- `TROUBLESHOOTING.md` - Solutions to common problems
- `DATABASE_SCHEMA_ALIGNMENT.md` - Database setup details
- `UI_MODERNIZATION_GUIDE.md` - How the UI was redesigned

## A Few Notes

- Passwords are stored in plain text (not recommended for real production use - you'd want to use BCrypt)
- CSRF protection is disabled for simplicity
- The project uses session-based authentication
- All the modern UI is 100% custom - no templates were copied!

## License & Credits

This project was built as a learning exercise and portfolio piece. Feel free to use it for your own learning, but please give credit where it's due.

The original base project structure was inspired by various Spring Boot e-commerce tutorials, but the UI and many features have been completely redesigned and modernized.

---

**Built with ❤️ using Spring Boot**

Got questions? Found a bug? Feel free to open an issue or reach out!

Happy coding! 🚀
