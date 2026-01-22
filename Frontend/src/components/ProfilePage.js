import React, { useEffect, useState } from "react";
import "./ProfilePage.css";

function ProfilePage({ user }) {
  const [profile, setProfile] = useState(null);
  const [orders, setOrders] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    if (!user?.clientId) {
      setError("Пользователь не авторизован");
      setLoading(false);
      return;
    }

    async function fetchData() {
      setLoading(true);
      setError(null);
      try {
        const profileRes = await fetch(`http://localhost:5000/api/clients/${user.clientId}`);
        if (!profileRes.ok) throw new Error("Ошибка при загрузке профиля");
        const profileData = await profileRes.json();

        const ordersRes = await fetch(`http://localhost:5000/api/orders/by-client/${user.clientId}`);
        if (!ordersRes.ok) throw new Error("Ошибка при загрузке заказов");
        const ordersData = await ordersRes.json();

        setProfile(profileData);
        setOrders(ordersData);
      } catch (e) {
        setError(e.message);
      } finally {
        setLoading(false);
      }
    }

    fetchData();
  }, [user]);

  if (loading) return <p className="profile-loading">Загрузка профиля...</p>;
  if (error) return <p className="profile-error">{error}</p>;
  if (!profile) return <p className="profile-error">Не удалось загрузить данные профиля</p>;

  return (
    <div className="profile-container">
      <h2>Личный кабинет</h2>

      <div className="profile-section">
        <p><strong>Имя:</strong> {profile.fullName}</p>
        <p><strong>Email:</strong> {profile.email || "Не указано"}</p>
        <p><strong>Телефон:</strong> {profile.phoneNumber || "Не указано"}</p>
      </div>

      <div className="orders-section">
        <h3>История заказов</h3>
        {orders.length === 0 ? (
          <p>У вас ещё нет заказов.</p>
        ) : (
          <ul className="orders-list">
            {orders.map((order) => (
              <li key={order.orderId} className="order-card">
                <p><strong>Заказ №:</strong> {order.orderId}</p>
                <p><strong>Дата создания:</strong> {new Date(order.creationDate).toLocaleDateString()}</p>
                <p><strong>Дата завершения:</strong> {order.completionDate ? new Date(order.completionDate).toLocaleDateString() : "В процессе"}</p>
                <p><strong>Статус заказа:</strong> {order.statusId}</p>
              </li>
            ))}
          </ul>
        )}
      </div>
    </div>
  );
}

export default ProfilePage;
