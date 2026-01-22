// src/api/apiService.js
import axios from "axios";

const api = axios.create({
  baseURL: "http://localhost:5000/api", // твой ASP.NET API адрес
});

export const getProducts = () => api.get("/products");
