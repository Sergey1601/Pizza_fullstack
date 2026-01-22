import React, { useState, useEffect } from "react";
import { Routes, Route, NavLink, useNavigate } from "react-router-dom";
import HomePage from "./components/HomePage";
import MenuPage from "./components/MenuPage";
import Cart from "./components/Cart";
import Checkout from "./components/Checkout";
import LoginPage from "./components/LoginPage";
import RegisterPage from "./components/RegisterPage";
import ProfilePage from "./components/ProfilePage";
import EmployeeLoginPage from "./components/EmployeeLoginPage";
import EmployeeOrdersPage from "./components/EmployeeOrdersPage";
import "./App.css";


function App() {
  const [cartItems, setCartItems] = useState([]);
  const [user, setUser] = useState(() => {
    const stored = localStorage.getItem("user");
    return stored ? JSON.parse(stored) : null;
  });
  const [employee, setEmployee] = useState(() => {
    const stored = localStorage.getItem("employee");
    return stored ? JSON.parse(stored) : null;
  });

  const navigate = useNavigate();

  useEffect(() => {
    if (user) {
      localStorage.setItem("user", JSON.stringify(user));
    } else {
      localStorage.removeItem("user");
    }

    if (employee) {
      localStorage.setItem("employee", JSON.stringify(employee));
    } else {
      localStorage.removeItem("employee");
    }
  }, [user, employee]);

  const addToCart = (product) => {
    const prod = { ...product, id: product.productId };
    setCartItems((prevItems) => {
      const existing = prevItems.find((i) => i.id === prod.id);
      if (existing) {
        return prevItems.map((i) =>
          i.id === prod.id ? { ...i, quantity: i.quantity + 1 } : i
        );
      }
      return [...prevItems, { ...prod, quantity: 1 }];
    });
  };

  const updateQuantity = (productId, delta) => {
    setCartItems((prevItems) =>
      prevItems
        .map((i) =>
          i.id === productId
            ? { ...i, quantity: Math.max(1, i.quantity + delta) }
            : i
        )
        .filter((i) => i.quantity > 0)
    );
  };

  const removeFromCart = (productId) => {
    setCartItems((prevItems) => prevItems.filter((i) => i.id !== productId));
  };

  const onSubmitOrder = async (orderData) => {
    try {
      const response = await fetch("http://localhost:5002/api/orders", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(orderData),
      });

      if (!response.ok) throw new Error("Ошибка при оформлении заказа");

      setCartItems([]);
      alert("Заказ оформлен!");
      navigate("/");
    } catch (error) {
      alert("Ошибка: " + error.message);
    }
  };

  const handleLogout = () => {
    setUser(null);
    setEmployee(null);
    localStorage.removeItem("user");
    localStorage.removeItem("employee");
    navigate("/");
  };

  const handleEmployeeLogin = (employeeData) => {
    setEmployee(employeeData);
    setUser(null); // отключить клиента если зашёл сотрудник
    navigate("/menu"); // можно перекинуть в админ-зону позже
  };

  return (
    <div className="App">
      <header className="App-header">
        <nav>
          <NavLink to="/" className={({ isActive }) => (isActive ? "active" : "")} end>
            Главная
          </NavLink>{" "}
          |{" "}
          <NavLink to="/menu" className={({ isActive }) => (isActive ? "active" : "")}>
            Меню
          </NavLink>{" "}
          |{" "}
          <NavLink to="/cart" className={({ isActive }) => (isActive ? "active" : "")}>
            Корзина ({cartItems.reduce((sum, item) => sum + item.quantity, 0)})
          </NavLink>{" "}
          |{" "}
          {user ? (
            <>
              <NavLink to="/profile" className={({ isActive }) => (isActive ? "active" : "")}>
                Профиль
              </NavLink>{" "}
              | Привет, {user.fullName || "Пользователь"}{" "}
              <button onClick={handleLogout} className="logout-button">
                Выйти
              </button>
            </>
          ) : employee ? (
            <>
              <span className="user-info">Сотрудник: {employee.fullName}</span>{" "}
              <button onClick={handleLogout} className="logout-button">
                Выйти
              </button>
              <NavLink to="/orders" className={({ isActive }) => (isActive ? "active" : "")}>Заказы</NavLink>{" "}|

            </>
          ) : (
            <>
              <NavLink to="/login" className={({ isActive }) => (isActive ? "active" : "")}>
                Войти
              </NavLink>{" "}
              |{" "}
              <NavLink to="/employee-login" className={({ isActive }) => (isActive ? "active" : "")}>
                Сотрудник
              </NavLink>
            </>
          )}
        </nav>
      </header>

      <main>
        <Routes>
          <Route path="/" element={<HomePage />} />
          <Route path="/menu" element={<MenuPage addToCart={addToCart} />} />
          <Route
            path="/cart"
            element={
              <Cart
                items={cartItems}
                updateQuantity={updateQuantity}
                removeFromCart={removeFromCart}
              />
            }
          />
          <Route
            path="/checkout"
            element={<Checkout cartItems={cartItems} onSubmitOrder={onSubmitOrder} />}
          />
          <Route path="/login" element={<LoginPage onLogin={setUser} />} />
          <Route path="/register" element={<RegisterPage />} />
          <Route path="/profile" element={<ProfilePage user={user} />} />
          <Route path="/employee-login" element={<EmployeeLoginPage onLogin={handleEmployeeLogin} />} />
          {employee && (<Route path="/orders" element={<EmployeeOrdersPage />} />)}

        </Routes>
      </main>
    </div>
  );
}

export default App;
