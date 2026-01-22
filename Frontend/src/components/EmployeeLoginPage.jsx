import React, { useState } from "react";
import { useNavigate } from "react-router-dom";
import "./LoginPage.css"; // Можно использовать тот же стиль

function EmployeeLoginPage({ onLogin }) {
  const [username, setUsername] = useState("");
  const [password, setPassword] = useState("");
  const navigate = useNavigate();

  const handleSubmit = async (e) => {
    e.preventDefault();

    try {
      const response = await fetch("http://localhost:5000/api/employees/login", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          username,
          password,
        }),
      });

      if (!response.ok) {
        const errorText = await response.text();
        throw new Error(errorText || "Ошибка при входе");
      }

      const employeeData = await response.json();

      // Сохраняем роль и данные сотрудника в localStorage
      localStorage.setItem("userType", "employee");
      localStorage.setItem("user", JSON.stringify(employeeData));

      onLogin(employeeData);
      navigate("/admin-panel"); // или куда ты хочешь отправить сотрудника
    } catch (error) {
      alert("Ошибка входа: " + error.message);
    }
  };

  return (
    <div className="login-page">
      <h2>Вход для сотрудников</h2>
      <form onSubmit={handleSubmit}>
        <input
          type="text"
          placeholder="Имя пользователя"
          value={username}
          onChange={(e) => setUsername(e.target.value)}
          required
        />
        <input
          type="password"
          placeholder="Пароль"
          value={password}
          onChange={(e) => setPassword(e.target.value)}
          required
        />
        <button type="submit">Войти</button>
      </form>
    </div>
  );
}

export default EmployeeLoginPage;
