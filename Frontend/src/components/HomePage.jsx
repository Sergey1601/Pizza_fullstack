import React from "react";
import "./HomePage.css";

function HomePage() {
  return (
    <div className="home-container">
      <header className="home-header">
        <img src="/logo300.png" alt="Pizza Logo" className="logo" />
        <h1>Добро пожаловать в нашу пиццерию!</h1>
        <p>Самая вкусная пицца в городе — горячая и ароматная.</p>
      </header>

      <section className="specials">
        <h2>Акции и предложения</h2>
        <ul>
          <li>🍕 При заказе 2 пицц — третья в подарок!</li>
          <li>🚚 Бесплатная доставка при заказе от 1000₽</li>
          <li>🎁 Скидка 10% при первом заказе</li>
        </ul>
      </section>

      <footer className="home-footer">
        <p>📞 Звоните: +7 (999) 123-45-67</p>
        <p>🕒 Мы работаем: 10:00 - 23:00 ежедневно</p>
      </footer>
    </div>
  );
}

export default HomePage;
