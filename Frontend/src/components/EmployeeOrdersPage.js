import React, { useEffect, useState } from "react";
import axios from "axios";
import './EmployeeOrdersPage.css';

function EmployeeOrdersPage() {
  const [orders, setOrders] = useState([]);

  useEffect(() => {
    axios.get("http://localhost:5000/api/orders/orders")
      .then((res) => setOrders(res.data))
      .catch((err) => console.error("Ошибка загрузки заказов:", err));
  }, []);

  return (
    <div className="orders-page">
      <h2>Заказы</h2>
      <table className="orders-table">
        <thead>
          <tr>
            <th>ID</th>
            <th>Клиент</th>
            <th>Сотрудник</th>
            <th>Дата создания</th>
            <th>Дата выполнения</th>
            <th>Статус</th>
            <th>Доставка</th>
            <th>Оплата</th>
            <th>Позиции</th>
            <th>Сумма</th>
          </tr>
        </thead>
        <tbody>
          {orders.map((order) => (
            <tr key={order.orderId}>
              <td>{order.orderId}</td>
              <td>{order.client}</td>
              <td>{order.employee}</td>
              <td>{order.creationDate}</td>
              <td>{order.completionDate || "-"}</td>
              <td>{order.status}</td>
              <td>{order.deliveryMethod}</td>
              <td>{order.paymentMethod}</td>
              <td>
                {order.items.map((item, index) => (
                  <div key={index}>
                    {item.productName} × {item.quantity} — {item.price} ₽
                  </div>
                ))}
              </td>
              <td>{order.total.toFixed(2)} ₽</td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}

export default EmployeeOrdersPage;
