import React, { useState } from "react";
import "./MenuPage.css";

const categories = ["Все", "Пицца", "Напитки", "Десерты", "Салаты", "Соусы", "Паста"];

const initialProducts = [
  { id: 1, name: "Маргарита", category: "Пицца", description: "Классическая пицца с томатами и сыром", price: 450, image: "/images/margarita.png", available: true },
  { id: 2, name: "Пепперони", category: "Пицца", description: "Пицца с пепперони и сыром", price: 450, image: "/images/pepperoni.png", available: true },
  { id: 3, name: "Кола", category: "Напитки", description: "Газированный напиток", price: 120, image: "/images/cola.png", available: true },
  { id: 4, name: "Тирамису", category: "Десерты", description: "Итальянский десерт", price: 250, image: "/images/tiramisu.png", available: false },
  { id: 5, name: "Цезарь", category: "Салаты", description: "Салат с курицей и сыром", price: 300, image: "/images/caesar.png", available: true },
  { id: 6, name: "Фри", category: "Соусы", description: "Картофель фри", price: 150, image: "/images/fries.png", available: true },
  { id: 7, name: "Барбекю", category: "Соусы", description: "Соус барбекю", price: 100, image: "/images/barbecue-sauce.png", available: true },
  { id: 8, name: "Овощной салат", category: "Салаты", description: "Свежие овощи", price: 280, image: "/images/veggie-salad.png", available: true },
  { id: 9, name: "Чизкейк с бананом", category: "Десерты", description: "Нежный чизкейк с бананом", price: 270, image: "/images/banana-cheesecake.png", available: false },
  { id: 10, name: "Паста Болоньезе", category: "Паста", description: "Итальянская паста с соусом Болоньезе", price: 480, image: "/images/Pasta.png", available: true },
];

function MenuPage() {
  const [selectedCategory, setSelectedCategory] = useState("Все");
  const [products, setProducts] = useState(initialProducts);
  const [newProduct, setNewProduct] = useState({ name: "", category: "", description: "", price: "", image: "", available: true });
  const [editingProduct, setEditingProduct] = useState(null);

  const isEmployee = localStorage.getItem("userType") === "employee";

  const filteredProducts = selectedCategory === "Все"
    ? products
    : products.filter(prod => prod.category === selectedCategory);

  const handleAddProduct = () => {
    const newId = Math.max(...products.map(p => p.id)) + 1;
    setProducts([...products, { ...newProduct, id: newId, price: parseFloat(newProduct.price) }]);
    setNewProduct({ name: "", category: "", description: "", price: "", image: "", available: true });
  };

  const handleDeleteProduct = (id) => {
    setProducts(products.filter(p => p.id !== id));
  };

  const handleSaveEdit = () => {
    setProducts(products.map(p => (p.id === editingProduct.id ? editingProduct : p)));
    setEditingProduct(null);
  };

  return (
    <div className="menu-page">
      <aside className="categories">
        <h2>Категории</h2>
        <ul>
          {categories.map(cat => (
            <li
              key={cat}
              className={cat === selectedCategory ? "active" : ""}
              onClick={() => setSelectedCategory(cat)}
              tabIndex={0}
              onKeyDown={e => { if (e.key === "Enter") setSelectedCategory(cat); }}
            >
              {cat}
            </li>
          ))}
        </ul>
      </aside>

      <section className="products">
        {isEmployee && (
          <div className="add-product-form">
            <h3>Добавить продукт</h3>
            <input placeholder="Название" value={newProduct.name} onChange={(e) => setNewProduct({ ...newProduct, name: e.target.value })} />
            <input placeholder="Описание" value={newProduct.description} onChange={(e) => setNewProduct({ ...newProduct, description: e.target.value })} />
            <input type="number" placeholder="Цена" value={newProduct.price} onChange={(e) => setNewProduct({ ...newProduct, price: e.target.value })} />
            <input placeholder="Изображение (URL)" value={newProduct.image} onChange={(e) => setNewProduct({ ...newProduct, image: e.target.value })} />
            <select value={newProduct.category} onChange={(e) => setNewProduct({ ...newProduct, category: e.target.value })}>
              <option value="">Выберите категорию</option>
              {categories.filter(c => c !== "Все").map(c => <option key={c} value={c}>{c}</option>)}
            </select>
            <div style={{ display: "flex", alignItems: "center", gap: "8px", marginBottom: "12px" }}>
              <input type="checkbox" checked={newProduct.available} onChange={(e) => setNewProduct({ ...newProduct, available: e.target.checked })} />
              <span>Доступен</span>
            </div>
            <div style={{ textAlign: "center" }}>
              <button onClick={handleAddProduct}>Добавить</button>
            </div>
          </div>
        )}

        {filteredProducts.length === 0 ? (
          <p>Нет в наличии</p>
        ) : (
          filteredProducts.map(product => (
            <div key={product.id} className="product-card">
              <img src={product.image} alt={product.name} />
              {editingProduct?.id === product.id ? (
                <>
                  <input value={editingProduct.name} onChange={(e) => setEditingProduct({ ...editingProduct, name: e.target.value })} />
                  <input value={editingProduct.description} onChange={(e) => setEditingProduct({ ...editingProduct, description: e.target.value })} />
                  <input type="number" value={editingProduct.price} onChange={(e) => setEditingProduct({ ...editingProduct, price: parseFloat(e.target.value) })} />
                  <input value={editingProduct.image} onChange={(e) => setEditingProduct({ ...editingProduct, image: e.target.value })} />
                  <select value={editingProduct.category} onChange={(e) => setEditingProduct({ ...editingProduct, category: e.target.value })}>
                    {categories.filter(c => c !== "Все").map(c => <option key={c} value={c}>{c}</option>)}
                  </select>
                  <label style={{ display: "flex", alignItems: "center", gap: "8px", marginBottom: "12px" }}>
                    <input type="checkbox" checked={editingProduct.available} onChange={(e) => setEditingProduct({ ...editingProduct, available: e.target.checked })} />
                    <span>Доступен</span>
                  </label>
                  <button onClick={handleSaveEdit}>Сохранить</button>
                  <button onClick={() => setEditingProduct(null)}>Отмена</button>
                </>
              ) : (
                <>
                  <h3>{product.name}</h3>
                  <p>{product.description}</p>
                  <p className="price">{product.price} ₽</p>
                  <button disabled={!product.available} className={!product.available ? "disabled" : ""}>
                    {product.available ? "В корзину" : "Нет в наличии"}
                  </button>
                  {isEmployee && (
                    <div className="employee-actions">
                      <button onClick={() => setEditingProduct(product)}>✏️</button>
                      <button onClick={() => handleDeleteProduct(product.id)}>🗑️</button>
                    </div>
                  )}
                </>
              )}
            </div>
          ))
        )}
      </section>
    </div>
  );
}

export default MenuPage;
