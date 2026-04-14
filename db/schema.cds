namespace ecommerce;
entity Categories{
    key ID: UUID;
    name: String;
}
entity Suppliers{
    key ID: UUID;
    name: String;
    email: String;
}
entity Products{
    key ID: UUID;
    name: String;
    price: String;
    stock: String;
    category: Association to Categories;
    supplier: Association to Suppliers;
}
entity Customers{
    key ID: UUID;
    name: String;
    email: String;
}
entity Orders{
    key ID: UUID;
    customer: Association to Customers;
    totalAmount: Decimal(10,2);
    status: String;
}
entity OrderItems{
    key ID: UUID;
    order: Association to Orders;
    product: Association to Products;
    quantity: Integer;
    price: Decimal(10,2);

}