const cds = require('@sap/cds');

module.exports = (srv) => {

    const { Products, Orders, OrderItems } = srv.entities;

    // ✅ Discount Logic
    srv.on('applyDiscount', async (req) => {
        const { productID } = req.data;

        const product = await SELECT.one.from(Products).where({ ID: productID });

        if (!product) return "Product not found";

        let discountedPrice = product.price;

        if (product.price > 1000) {
            discountedPrice = product.price * 0.9; // 10% discount
        }

        await UPDATE(Products)
            .set({ price: discountedPrice })
            .where({ ID: productID });

        return "Discount applied";
    });

    // ✅ Order Creation
    srv.on('createOrder', async (req) => {

        const { customerID, items } = req.data;

        let total = 0;

        for (let item of items) {
            const product = await SELECT.one.from(Products).where({ ID: item.productID });

            if (!product) req.error(400, "Invalid product");

            total += product.price * item.quantity;
        }

        const orderID = cds.utils.uuid();

        await INSERT.into(Orders).entries({
            ID: orderID,
            customer_ID: customerID,
            totalAmount: total,
            status: 'Created'
        });

        for (let item of items) {
            const product = await SELECT.one.from(Products).where({ ID: item.productID });

            await INSERT.into(OrderItems).entries({
                ID: cds.utils.uuid(),
                order_ID: orderID,
                product_ID: item.productID,
                quantity: item.quantity,
                price: product.price
            });
        }

        return "Order Created Successfully";
    });

};