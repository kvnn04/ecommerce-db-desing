CREATE TABLE `Categoria` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `created_at` timestamp DEFAULT (now()),
  `updated_at` timestamp DEFAULT (now())
);

CREATE TABLE `Producto` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text,
  `categoria_id` integer,
  `created_at` timestamp DEFAULT (now()),
  `updated_at` timestamp DEFAULT (now())
);

CREATE TABLE `product_variants` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `producto_id` integer,
  `sku` varchar(50) UNIQUE NOT NULL,
  `talle` varchar(20),
  `color` varchar(50),
  `precio` decimal(10,2) NOT NULL,
  `stock` integer NOT NULL DEFAULT 0,
  `created_at` timestamp DEFAULT (now()),
  `updated_at` timestamp DEFAULT (now())
);

CREATE TABLE `product_images` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `producto_id` integer,
  `url_imagen` varchar(255) NOT NULL,
  `es_portada` boolean DEFAULT false,
  `created_at` timestamp DEFAULT (now())
);

CREATE TABLE `Usuario` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `username` varchar(50) UNIQUE NOT NULL,
  `email` varchar(100) UNIQUE NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `rol` varchar(20) DEFAULT 'customer',
  `created_at` timestamp DEFAULT (now()),
  `updated_at` timestamp DEFAULT (now())
);

CREATE TABLE `cart_items` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `id_usuario` integer,
  `id_product_variants` integer,
  `quantity` integer NOT NULL DEFAULT 1,
  `created_at` timestamp DEFAULT (now()),
  `updated_at` timestamp DEFAULT (now())
);

CREATE TABLE `Orders` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `user_id` integer,
  `order_date` timestamp DEFAULT (now()),
  `status` varchar(20) DEFAULT 'pendiente',
  `total_price` decimal(10,2) NOT NULL,
  `updated_at` timestamp DEFAULT (now())
);

CREATE TABLE `Order_items` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `order_id` integer,
  `variant_id` integer,
  `quantity` integer NOT NULL,
  `price_at_purchase` decimal(10,2) NOT NULL,
  `created_at` timestamp DEFAULT (now())
);

CREATE INDEX `idx_producto_nombre` ON `Producto` (`nombre`);

CREATE INDEX `idx_producto_categoria` ON `Producto` (`categoria_id`);

CREATE INDEX `idx_variants_sku` ON `product_variants` (`sku`);

CREATE INDEX `idx_variants_producto` ON `product_variants` (`producto_id`);

CREATE INDEX `idx_img_producto` ON `product_images` (`producto_id`);

CREATE INDEX `idx_usuario_email` ON `Usuario` (`email`);

CREATE INDEX `idx_usuario_username` ON `Usuario` (`username`);

CREATE INDEX `idx_cart_usuario` ON `cart_items` (`id_usuario`);

CREATE INDEX `idx_orders_usuario` ON `Orders` (`user_id`);

CREATE INDEX `idx_orders_status` ON `Orders` (`status`);

CREATE INDEX `idx_orders_fecha` ON `Orders` (`order_date`);

CREATE INDEX `idx_items_orden` ON `Order_items` (`order_id`);

ALTER TABLE `Producto` ADD FOREIGN KEY (`categoria_id`) REFERENCES `Categoria` (`id`);

ALTER TABLE `product_variants` ADD FOREIGN KEY (`producto_id`) REFERENCES `Producto` (`id`);

ALTER TABLE `product_images` ADD FOREIGN KEY (`producto_id`) REFERENCES `Producto` (`id`);

ALTER TABLE `cart_items` ADD FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id`);

ALTER TABLE `cart_items` ADD FOREIGN KEY (`id_product_variants`) REFERENCES `product_variants` (`id`);

ALTER TABLE `Orders` ADD FOREIGN KEY (`user_id`) REFERENCES `Usuario` (`id`);

ALTER TABLE `Order_items` ADD FOREIGN KEY (`order_id`) REFERENCES `Orders` (`id`);

ALTER TABLE `Order_items` ADD FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`);
