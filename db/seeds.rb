puts "Creando productos de ejemplo..."

Product.create!([
  {
    name: "Laptop Gaming HP",
    description: "Laptop para gaming con RTX 4060, 16GB RAM",
    price: 1299.99,
    stock: 15,
    sku: "LAP-HP-GAM001",
    active: true
  },
  {
    name: "Mouse Inalámbrico Logitech",
    description: "Mouse ergonómico inalámbrico 2400 DPI",
    price: 45.50,
    stock: 30,
    sku: "MOU-LOG-002",
    active: true
  },
  {
    name: "Teclado Mecánico Redragon",
    description: "Teclado mecánico RGB switches blue",
    price: 89.99,
    stock: 8,
    sku: "TEC-RED-003",
    active: true
  },
  {
    name: "Monitor 24\" Samsung",
    description: "Monitor Full HD 144Hz",
    price: 199.99,
    stock: 5,
    sku: "MON-SAM-004",
    active: true
  }
])

puts "✅ #{Product.count} productos creados!"