import React, { useEffect, useState } from "react";
import ProfilePage from "./ProfilePage";
import Checkout from "./Checkout";

function ClientArea({ user, cartItems, clearCart }) {
  const [profile, setProfile] = useState(null);
  const [orders, setOrders] = useState([]);
  const [loading, setLoading] = useState(true);

  // Загрузка профиля и заказов при монтировании или смене пользователя
  useEffect(() => {
    if (!user?.clientId) return;

    const loadClientData = async () => {
      try {
        setLoading(true);

        const [profileRes, ordersRes] = await Promise.all([
          fetch(`http://localhost:5000/api/clients/${user.clientId}`),
          fetch(`http://localhost:5000/api/orders/by-client/${user.clientId}`),
        ]);

        if (!profileRes.ok || !ordersRes.ok) {
          throw new Error("Ошибка при загрузке данных клиента");
        }

        const profileData = await profileRes.json();
        const ordersData = await ordersRes.json();

        setProfile(profileData);
        setOrders(ordersData);
      } catch (err) {
        alert("Ошибка: " + err.message);
      } finally {
        setLoading(false);
      }
    };

    loadClientData();
  }, [user]);

  // Обработка оформления заказа
  const handleSubmitOrder = async (orderData) => {
    try {
      const response = await fetch("http://localhost:5000/api/orders", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          ...orderData,
          clientId: user.clientId,
        }),
      });

      if (!response.ok) {
        throw new Error("Ошибка при оформлении заказа");
      }

      const newOrder = await response.json();
      setOrders(prev => [newOrder, ...prev]); // Добавляем в начало списка

      if (clearCart) clearCart();
    } catch (err) {
      alert(err.message);
    }
  };

  if (!user) return <p>Пользователь не авторизован</p>;
  if (loading) return <p>Загрузка данных...</p>;
  if (!profile) return <p>Не удалось загрузить профиль</p>;

  return (
    <div className="client-area">
      <ProfilePage
        user={user}
        profile={profile}
        orders={orders}
      />
      <Checkout
        cartItems={cartItems}
        onSubmitOrder={handleSubmitOrder}
        clearCart={clearCart}
      />
    </div>
  );
}

export default ClientArea;
