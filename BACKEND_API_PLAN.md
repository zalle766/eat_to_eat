# خادم Node.js مع قاعدة البيانات

## المميزات:
- ✅ قاعدة بيانات حقيقية (MySQL/PostgreSQL)
- ✅ API RESTful كامل
- ✅ إدارة المستخدمين والمطاعم
- ✅ نظام طلبات متكامل
- ✅ لوحة تحكم إدارية

## الهيكل المقترح:
```
backend/
├── server.js
├── config/
│   └── database.js
├── models/
│   ├── User.js
│   ├── Restaurant.js
│   └── Order.js
├── routes/
│   ├── auth.js
│   ├── users.js
│   ├── restaurants.js
│   └── orders.js
├── middleware/
│   └── auth.js
└── package.json
```

## مثال على API:
```javascript
// تسجيل المستخدمين
POST /api/auth/register
{
  "firstName": "أحمد",
  "lastName": "محمد",
  "email": "ahmed@example.com",
  "password": "password123",
  "city": "الدار البيضاء",
  "neighborhood": "المعاريف"
}

// تسجيل الدخول
POST /api/auth/login
{
  "email": "ahmed@example.com",
  "password": "password123"
}

// الحصول على المطاعم
GET /api/restaurants?city=الدار البيضاء&cuisine=مغربي

// إنشاء طلب
POST /api/orders
{
  "restaurantId": 1,
  "items": [
    {"name": "طاجين لحم", "price": 45, "quantity": 1}
  ],
  "deliveryAddress": "شارع محمد الخامس، المعاريف"
}
```
