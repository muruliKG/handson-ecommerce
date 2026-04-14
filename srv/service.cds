using ecommerce from '../db/schema';

service EcommerceService {

    entity Products    as projection on ecommerce.Products;
    entity Categories  as projection on ecommerce.Categories;
    entity Suppliers   as projection on ecommerce.Suppliers;
    entity Customers   as projection on ecommerce.Customers;
    entity Orders      as projection on ecommerce.Orders;
    entity OrderItems  as projection on ecommerce.OrderItems;

    // 🔥 Custom Actions
    action applyDiscount(productID: UUID) returns String;

    action createOrder(
        customerID: UUID,
        items: many {
            productID : UUID;
            quantity  : Integer;
        }
    ) returns String;

    // 🔐 Role-Based Security
    annotate Products with @restrict: [
        { grant: 'READ', to: 'Viewer' },
        { grant: '*', to: 'Admin' }
    ];

}