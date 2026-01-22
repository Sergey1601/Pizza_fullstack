import React, { useState } from "react";
import "./Checkout.css";

function Checkout({ cartItems }) {
  const [formData, setFormData] = useState({
    name: "",
    phone: "",
    address: "",
    paymentMethod: "cash",
    comment: "",
    promoCode: "",
  });

  const [submitting, setSubmitting] = useState(false);
  const [message, setMessage] = useState(null);

  const handleChange = (e) => {
    const { name, value } = e.target;
    setFormData((prev) => ({ ...prev, [name]: value }));
  };

  const onSubmitOrder = async (orderData) => {
    const response = await fetch("http://localhost:5000/api/orders", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(orderData),
    });

    if (!response.ok) {
      const errorText = await response.text();
      throw new Error(errorText || "Ошибка при отправке заказа");
    }

    return response.json();
  };

  const handleSubmit = async (e) => {
    e.preventDefault();

    const { name, phone, address, paymentMethod, comment, promoCode } = formData;

    if (!name || !phone || !address) {
      alert("Пожалуйста, заполните все поля");
      return;
    }

    if (cartItems.length === 0) {
      alert("Корзина пуста");
      return;
    }

    const orderData = {
      customer: { name, phone, address },
      items: cartItems,
      paymentMethod,
      total: cartItems.reduce((sum, item) => sum + item.price * item.quantity, 0),
      date: new Date().toISOString(),
      comment,
      promoCode,
    };

    setSubmitting(true);
    setMessage(null);

    try {
      const result = await onSubmitOrder(orderData);
      setMessage(`Заказ успешно оформлен! Номер заказа: ${result.orderId || "неизвестен"}`);
      setFormData({
        name: "",
        phone: "",
        address: "",
        paymentMethod: "cash",
        comment: "",
        promoCode: "",
      });
    } catch (error) {
      setMessage(`Ошибка: ${error.message}`);
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <div className="checkout-container">
      <h2>Оформление заказа</h2>

      <form onSubmit={handleSubmit} className="checkout-form">
        <label>
          Имя:
          <input
            type="text"
            name="name"
            value={formData.name}
            onChange={handleChange}
            placeholder="Ваше имя"
            required
          />
        </label>

        <label>
          Телефон:
          <input
            type="tel"
            name="phone"
            value={formData.phone}
            onChange={handleChange}
            placeholder="+7 (___) ___-__-__"
            required
          />
        </label>

        <label>
          Адрес доставки:
          <textarea
            name="address"
            value={formData.address}
            onChange={handleChange}
            placeholder="Улица, дом, квартира"
            required
          />
        </label>

        <label>
          Комментарий к заказу:
          <textarea
            name="comment"
            value={formData.comment}
            onChange={handleChange}
            placeholder="Например: без лука, позвонить заранее"
          />
        </label>

        <label>
          Промокод:
          <input
            type="text"
            name="promoCode"
            value={formData.promoCode}
            onChange={handleChange}
            placeholder="Введите промокод"
          />
        </label>

        <fieldset className="payment-methods">
          <legend>Способ оплаты:</legend>
          <label>
            <input
              type="radio"
              name="paymentMethod"
              value="cash"
              checked={formData.paymentMethod === "cash"}
              onChange={handleChange}
            />
            Наличные
          </label>
          <label>
            <input
              type="radio"
              name="paymentMethod"
              value="card"
              checked={formData.paymentMethod === "card"}
              onChange={handleChange}
            />
            Картой при получении
          </label>
          <label>
            <input
              type="radio"
              name="paymentMethod"
              value="online"
              checked={formData.paymentMethod === "online"}
              onChange={handleChange}
            />
            Онлайн
          </label>
        </fieldset>

        <h3>Ваш заказ:</h3>
        <ul className="order-list">
          {cartItems.map((item) => (
  <li key={item.id}>
    {item.productName} — {item.quantity} × {item.price} ₽ = {item.quantity * item.price} ₽
  </li>
))}

        </ul>

        <p className="order-total">
          <strong>Итого: </strong>
          {cartItems.reduce((sum, item) => sum + item.price * item.quantity, 0)} ₽
        </p>

        <button type="submit" disabled={submitting}>
          {submitting ? "Отправка..." : "Подтвердить заказ"}
        </button>
      </form>

      {message && <p className="order-message">{message}</p>}
    </div>
  );
}

export default Checkout;
