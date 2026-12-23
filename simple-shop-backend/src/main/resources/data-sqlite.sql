INSERT OR REPLACE INTO user (id, username, password, nickname, phone)
VALUES (1, 'test', '123456', '测试用户', '13900000000');

INSERT OR REPLACE INTO product (id, name, category, price, stock, image_url, description)
VALUES
(1, '软抄笔记本', '文具', 12.00, 100, 'https://placehold.co/600x400?text=Notebook', 'A5 大小，80 页，适合日常记录。'),
(2, '中性笔', '文具', 3.50, 200, 'https://placehold.co/600x400?text=Pen', '0.5mm 黑色笔芯，书写顺滑。'),
(3, '保温杯', '日用品', 49.00, 60, 'https://placehold.co/600x400?text=Cup', '500ml 不锈钢保温杯。'),
(4, '抽纸', '日用品', 19.90, 80, 'https://placehold.co/600x400?text=Tissue', '3 层加厚，一提 6 包。'),
(5, '苏打饼干', '食品', 15.00, 50, 'https://placehold.co/600x400?text=Biscuit', '独立小包装，咸香口味。'),
(6, '便签本', '文具', 8.00, 120, 'https://placehold.co/600x400?text=Notes', '可反复粘贴，100 张。');
