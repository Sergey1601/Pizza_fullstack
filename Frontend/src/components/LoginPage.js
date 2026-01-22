import React, { useState } from "react";
import { useNavigate } from "react-router-dom";
import "./LoginPage.css";

function LoginPage({ onLogin }) {
  const [phoneNumber, setPhoneNumber] = useState("");
  const [password, setPassword] = useState("");
  const [errorMessage, setErrorMessage] = useState(""); // Новое состояние
  const navigate = useNavigate();

  const handleSubmit = async (e) => {
    e.preventDefault();

    try {
      const response = await fetch("http://localhost:5000/api/clients/login", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          phoneNumber,
          password,
        }),
      });

      if (!response.ok) {
        const errorText = await response.text();
        setErrorMessage(errorText || "Неверный номер телефона или пароль");
        return;
      }

      const userData = await response.json();

      localStorage.setItem("userType", "client");
      localStorage.setItem("user", JSON.stringify(userData));

      setErrorMessage(""); // Очистить сообщение об ошибке при успехе
      onLogin(userData);
      navigate("/profile");
    } catch (error) {
      setErrorMessage("Произошла ошибка: " + error.message);
    }
  };

  return (
    <div className="login-page">
      <h2>Вход для клиентов</h2>
      <form onSubmit={handleSubmit}>
        <input
          type="text"
          placeholder="Номер телефона"
          value={phoneNumber}
          onChange={(e) => setPhoneNumber(e.target.value)}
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

      {errorMessage && (
        <div className="error-message">{errorMessage}</div>
      )}

      <p>
        Нет аккаунта?{" "}
        <button
          type="button"
          onClick={() => navigate("/register")}
          className="register-button"
        >
          Зарегистрироваться
        </button>
      </p>
    </div>
  );
}

export default LoginPage;
