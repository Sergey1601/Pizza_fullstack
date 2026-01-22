import React from "react";
import { useNavigate } from "react-router-dom";
import "./Cart.css";

function Cart({ items, updateQuantity, removeFromCart }) {
  const navigate = useNavigate();

  if (items.length === 0) {
    return <p>Корзина пуста</p>;
  }

  const totalPrice = items.reduce(
    (sum, item) => sum + item.price * item.quantity,
    0
  );

  const handleCheckout = () => {
    navigate("/checkout");
  };

  return (
    <div className="cart-container">
      <h2>Корзина</h2>
      <ul className="cart-list">
        {items.map((item) => (
          <li key={item.id} className="cart-item">
            <div className="cart-item-info">
              <strong>{item.productName}</strong>
              <p>
                {item.quantity} × {item.price} ₽ = {item.quantity * item.price} ₽
              </p>
            </div>
            <div className="cart-item-controls">
              <button onClick={() => updateQuantity(item.id, +1)}>+</button>
              <button onClick={() => updateQuantity(item.id, -1)}>-</button>
              <button onClick={() => removeFromCart(item.id)}>Удалить</button>
            </div>
          </li>
        ))}
      </ul>
      <div className="cart-total">
        <strong>Итого: {totalPrice} ₽</strong>
      </div>
      <button onClick={handleCheckout} className="checkout-button">
        Оформить заказ
      </button>
    </div>
  );
}

export default Cart;
