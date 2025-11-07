# Eat to Eat API Documentation

## Base URL
```
http://localhost:8000/api
```

## Authentication
All API endpoints require authentication using Laravel Sanctum tokens.

### Headers
```
Authorization: Bearer {token}
Content-Type: application/json
Accept: application/json
```

## Endpoints

### Authentication

#### Register
```http
POST /register
```

**Body:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password",
  "password_confirmation": "password",
  "role": "customer",
  "phone": "+1234567890",
  "address": "123 Main St",
  "latitude": 30.0444,
  "longitude": 31.2357
}
```

**Response:**
```json
{
  "success": true,
  "message": "User registered successfully",
  "data": {
    "user": {
      "id": 1,
      "name": "John Doe",
      "email": "john@example.com",
      "role": "customer"
    },
    "token": "1|abc123...",
    "token_type": "Bearer"
  }
}
```

#### Login
```http
POST /login
```

**Body:**
```json
{
  "email": "john@example.com",
  "password": "password"
}
```

#### Logout
```http
POST /logout
```

### Restaurants

#### Get All Restaurants
```http
GET /restaurants
```

**Query Parameters:**
- `latitude` (optional): User latitude for distance calculation
- `longitude` (optional): User longitude for distance calculation
- `radius` (optional): Search radius in kilometers (default: 10)
- `category` (optional): Filter by food category
- `search` (optional): Search by restaurant name

**Response:**
```json
{
  "success": true,
  "data": {
    "data": [
      {
        "id": 1,
        "name": "مطعم الأصالة",
        "description": "مطعم يقدم أشهى الأطباق العربية",
        "address": "123 Main Street, Cairo",
        "latitude": 30.0444,
        "longitude": 31.2357,
        "rating": 4.5,
        "total_reviews": 150,
        "delivery_fee": 15.00,
        "is_open": true,
        "logo": "path/to/logo.jpg",
        "cover_image": "path/to/cover.jpg"
      }
    ],
    "current_page": 1,
    "per_page": 15,
    "total": 1
  }
}
```

#### Get Restaurant Details
```http
GET /restaurants/{id}
```

#### Create Restaurant (Restaurant Owner Only)
```http
POST /restaurants
```

**Body:**
```json
{
  "name": "مطعم جديد",
  "description": "وصف المطعم",
  "address": "123 Main Street",
  "latitude": 30.0444,
  "longitude": 31.2357,
  "phone": "+1234567890",
  "email": "restaurant@example.com",
  "opening_time": "09:00",
  "closing_time": "23:00",
  "delivery_fee": 15.00,
  "delivery_radius": 10
}
```

### Products

#### Get All Products
```http
GET /products
```

**Query Parameters:**
- `restaurant_id` (optional): Filter by restaurant
- `category` (optional): Filter by category
- `search` (optional): Search by product name

#### Get Restaurant Products
```http
GET /restaurants/{id}/products
```

#### Create Product (Restaurant Owner Only)
```http
POST /products
```

**Body:**
```json
{
  "restaurant_id": 1,
  "name": "كباب مشوي",
  "description": "كباب مشوي طازج مع الأرز",
  "price": 45.00,
  "category": "Grilled",
  "preparation_time": 20
}
```

### Orders

#### Get User Orders
```http
GET /orders
```

**Query Parameters:**
- `status` (optional): Filter by order status

#### Create Order
```http
POST /orders
```

**Body:**
```json
{
  "restaurant_id": 1,
  "items": [
    {
      "product_id": 1,
      "quantity": 2,
      "notes": "بدون بصل"
    }
  ],
  "delivery_address": "456 Delivery Street",
  "delivery_latitude": 30.0544,
  "delivery_longitude": 31.2457,
  "notes": "اتصل بي عند الوصول"
}
```

#### Get Order Details
```http
GET /orders/{id}
```

#### Update Order Status
```http
PUT /orders/{id}/status
```

**Body:**
```json
{
  "status": "confirmed"
}
```

**Status Values:**
- `pending`: في الانتظار
- `confirmed`: تم التأكيد
- `preparing`: قيد التحضير
- `ready`: جاهز للاستلام
- `picked_up`: تم الاستلام
- `delivered`: تم التسليم
- `cancelled`: ملغي

### Courier

#### Get Available Orders (Courier Only)
```http
GET /courier/available-orders
```

#### Accept Order (Courier Only)
```http
POST /courier/accept-order/{orderId}
```

#### Update Location (Courier Only)
```http
PUT /courier/update-location
```

**Body:**
```json
{
  "latitude": 30.0444,
  "longitude": 31.2357
}
```

#### Toggle Availability (Courier Only)
```http
PUT /courier/toggle-availability
```

### Reviews

#### Create Review
```http
POST /reviews
```

**Body:**
```json
{
  "reviewable_type": "restaurant",
  "reviewable_id": 1,
  "rating": 5,
  "comment": "مطعم ممتاز!"
}
```

#### Get Reviews
```http
GET /reviews/{type}/{id}
```

### Notifications

#### Get User Notifications
```http
GET /notifications
```

#### Mark Notification as Read
```http
PUT /notifications/{id}/read
```

#### Mark All Notifications as Read
```http
PUT /notifications/read-all
```

### User Profile

#### Get User Profile
```http
GET /user
```

#### Update User Profile
```http
PUT /user
```

**Body:**
```json
{
  "name": "John Doe",
  "phone": "+1234567890",
  "address": "123 Main Street",
  "latitude": 30.0444,
  "longitude": 31.2357
}
```

#### Upload Avatar
```http
POST /user/avatar
```

**Body:** `multipart/form-data`
- `avatar`: Image file

## Error Responses

### Validation Error (422)
```json
{
  "success": false,
  "message": "Validation errors",
  "errors": {
    "email": ["The email field is required."],
    "password": ["The password field is required."]
  }
}
```

### Unauthorized (401)
```json
{
  "success": false,
  "message": "Unauthenticated"
}
```

### Forbidden (403)
```json
{
  "success": false,
  "message": "Insufficient permissions"
}
```

### Not Found (404)
```json
{
  "success": false,
  "message": "Resource not found"
}
```

### Server Error (500)
```json
{
  "success": false,
  "message": "Internal server error"
}
```

## Rate Limiting

API requests are rate limited to prevent abuse:
- 60 requests per minute per user
- 1000 requests per hour per user

## WebSocket Events (Pusher)

### Order Status Updates
**Channel:** `order.{orderId}`
**Event:** `status-updated`

**Data:**
```json
{
  "order_id": 1,
  "status": "preparing",
  "message": "Order is being prepared"
}
```

### New Order Notifications
**Channel:** `restaurant.{restaurantId}`
**Event:** `new-order`

**Data:**
```json
{
  "order_id": 1,
  "order_number": "ETO-000001",
  "total_price": 75.00,
  "customer_name": "John Doe"
}
```

### Courier Assignment
**Channel:** `courier.{courierId}`
**Event:** `order-assigned`

**Data:**
```json
{
  "order_id": 1,
  "restaurant_name": "مطعم الأصالة",
  "delivery_address": "456 Delivery Street"
}
```

## Testing

### Test Data
Use the seeded test accounts for testing:
- Admin: admin@eattoeat.com / password
- Restaurant: restaurant@eattoeat.com / password
- Courier: courier@eattoeat.com / password
- Customer: customer@eattoeat.com / password

### Postman Collection
Import the provided Postman collection for easy API testing.

---

**API Version:** 1.0  
**Last Updated:** 2024-01-01
