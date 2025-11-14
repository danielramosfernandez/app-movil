const express = require('express');
const cors = require('cors');
const app = express();

app.use(cors());
app.use(express.json());

let products = [
  { id: 1, nombre: 'Producto A', precio: 10 },
  { id: 2, nombre: 'Producto B', precio: 20 },
  { id: 3, nombre: 'Producto C', precio: 30 }
];

app.get('/productos', (req, res) => res.json(products));

app.post('/productos', (req, res) => {
  const { nombre, precio } = req.body;
  const newProduct = { id: products.length + 1, nombre, precio };
  products.push(newProduct);
  res.status(201).json(newProduct);
});

app.delete('/productos/:id', (req, res) => {
  const id = parseInt(req.params.id);
  products = products.filter(p => p.id !== id);
  res.json({ message: 'Producto eliminado' });
});

app.listen(8080, () => console.log('Servidor corriendo en http://localhost:8080'));
