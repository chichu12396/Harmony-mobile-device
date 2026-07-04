-- =========================================================
-- 1. 用户表 (严格对齐 UserModel.ets -> UserProfile)
-- =========================================================
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `phone` varchar(20) DEFAULT NULL COMMENT '手机号',
  `nickname` varchar(50) DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(500) DEFAULT NULL COMMENT '头像网图链接',
  `register_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户主表';

-- =========================================================
-- 2. 场馆/影院表 (严格对齐 VenueModel.ets -> VenueItem)
-- =========================================================
DROP TABLE IF EXISTS `venue`;
CREATE TABLE `venue` (
  `venue_id` varchar(50) NOT NULL COMMENT '场馆ID',
  `type` varchar(50) NOT NULL COMMENT '分类: cinema 或 venue',
  `name` varchar(100) NOT NULL COMMENT '场馆/影院名称',
  `city` varchar(50) NOT NULL COMMENT '城市 (如: 北京)',
  `address` varchar(200) NOT NULL COMMENT '详细地址',
  `brand` varchar(100) DEFAULT NULL COMMENT '品牌 (如: 万达影城)',
  `min_price` decimal(10,2) DEFAULT '0.00' COMMENT '起步价',
  `distance` varchar(50) DEFAULT NULL COMMENT '距离 (如: 3.2km)',
  `tags` varchar(500) DEFAULT NULL COMMENT '标签 (存储JSON字符串, 如 ["退票", "改签"])',
  `rating` varchar(50) DEFAULT NULL COMMENT '好评度 (如: 100%)',
  `fans_count` varchar(50) DEFAULT NULL COMMENT '粉丝数',
  `is_recommended_brand` tinyint(1) DEFAULT '0' COMMENT '是否必看厂牌: 1是0否',
  `is_recommended_venue` tinyint(1) DEFAULT '0' COMMENT '是否知名场馆: 1是0否',
  `image_url` varchar(500) DEFAULT NULL COMMENT '场馆图片/品牌logo网图链接',
  PRIMARY KEY (`venue_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='场馆与影院表';

-- =========================================================
-- 3. 演出/活动表 (严格对齐 PublicEventModel.ets -> PublicEventItem)
-- =========================================================
DROP TABLE IF EXISTS `event`;
CREATE TABLE `event` (
  `event_id` varchar(50) NOT NULL COMMENT '活动ID',
  `venue_id` varchar(50) DEFAULT NULL COMMENT '关联的场馆ID',
  `title` varchar(200) NOT NULL COMMENT '活动标题',
  `category` varchar(50) DEFAULT NULL COMMENT '分类 (Concert, Movie, Drama等)',
  `cover_image` varchar(500) DEFAULT NULL COMMENT '海报网图链接',
  `description` text COMMENT '详细描述',
  `city` varchar(50) DEFAULT NULL COMMENT '城市 (如: 全国, 上海)',
  `venue_name` varchar(100) DEFAULT NULL COMMENT '场馆名称 (方便UI直接展示)',
  `start_time` varchar(100) DEFAULT NULL COMMENT '开始时间 (如: 2026.06.01)',
  `min_price` decimal(10,2) DEFAULT '0.00' COMMENT '最低票价',
  `original_price` decimal(10,2) DEFAULT NULL COMMENT '原价 (用于今日秒杀的划线价)',
  `tags` varchar(500) DEFAULT NULL COMMENT '标签 (存储JSON字符串, 如 ["即将开票"])',
  `score` varchar(10) DEFAULT NULL COMMENT '评分 (如: 9.6)',
  `duration` varchar(50) DEFAULT NULL COMMENT '时长 (如: 120分钟)',
  PRIMARY KEY (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='演出活动表';

-- =========================================================
-- 4. 演出排期/场次表 (严格对齐 CinemaScheduleModel.ets -> ShowSessionItem)
-- =========================================================
DROP TABLE IF EXISTS `show_session`;
CREATE TABLE `show_session` (
  `show_id` int NOT NULL AUTO_INCREMENT COMMENT '场次ID',
  `event_id` varchar(50) NOT NULL COMMENT '关联的活动/电影ID',
  `show_time` varchar(100) NOT NULL COMMENT '放映/演出时间 (如: 2026-05-09 14:30:00)',
  `hall_name` varchar(100) NOT NULL COMMENT '影厅/展厅名称 (如: 1号激光厅)',
  `available_stock` int DEFAULT '0' COMMENT '剩余库存',
  `price` decimal(10,2) DEFAULT '0.00' COMMENT '当前场次单价',
  `vip_price` decimal(10,2) DEFAULT '0.00' COMMENT 'VIP/影城卡价',
  `lang_version` varchar(50) DEFAULT '国语 2D' COMMENT '语言版本',
  PRIMARY KEY (`show_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='排期场次表';

-- =========================================================
-- 5. 座位表 (严格对齐 SeatModel.ets -> SeatItem)
-- =========================================================
DROP TABLE IF EXISTS `seat`;
CREATE TABLE `seat` (
  `seat_id` int NOT NULL AUTO_INCREMENT COMMENT '座位ID',
  `show_id` int NOT NULL COMMENT '关联的场次ID',
  `row_num` int NOT NULL COMMENT '排号',
  `col_num` int NOT NULL COMMENT '座号',
  `price` decimal(10,2) NOT NULL COMMENT '当前座位价格',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态: 0可选, 1已售',
  PRIMARY KEY (`seat_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='物理座位表';

-- =========================================================
-- 6. 订单主表 (严格对齐 OrderModel.ets -> OrderItem)
-- =========================================================
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `order_id` bigint NOT NULL COMMENT '订单号 (JS时间戳是13位，需用BIGINT)',
  `user_id` int NOT NULL COMMENT '购买用户ID',
  `show_id` int NOT NULL COMMENT '购买的场次ID',
  `total_amount` decimal(10,2) NOT NULL COMMENT '订单总金额',
  `order_status` tinyint NOT NULL DEFAULT '0' COMMENT '状态: 0待支付, 1已支付/待观演, 2待评价, 3已完成, 4已取消',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '下单时间',
  PRIMARY KEY (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单主表';

-- =========================================================
-- 7. 观演人信息表 (严格对齐 UserExtrasModel.ets -> AttendeeItem)
-- =========================================================
DROP TABLE IF EXISTS `attendee`;
CREATE TABLE `attendee` (
  `attendee_id` int NOT NULL AUTO_INCREMENT COMMENT '观演人ID',
  `user_id` int NOT NULL COMMENT '归属用户ID',
  `real_name` varchar(100) NOT NULL COMMENT '真实姓名',
  `id_card` varchar(50) NOT NULL COMMENT '身份证号',
  PRIMARY KEY (`attendee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='实名观演人表';

-- =========================================================
-- 8. 票务明细表 (严格对齐 OrderModel.ets -> TicketItem)
-- =========================================================
DROP TABLE IF EXISTS `ticket`;
CREATE TABLE `ticket` (
  `ticket_id` int NOT NULL AUTO_INCREMENT COMMENT '票ID',
  `order_id` bigint NOT NULL COMMENT '关联订单号',
  `seat_id` int NOT NULL COMMENT '绑定的座位ID',
  `attendee_id` int NOT NULL COMMENT '绑定的观演人ID',
  `ticket_price` decimal(10,2) NOT NULL COMMENT '单张票价',
  PRIMARY KEY (`ticket_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='票务明细表';
ALTER TABLE `orders` ADD COLUMN `event_title` VARCHAR(100) COMMENT '快照：电影名';
ALTER TABLE `orders` ADD COLUMN `seats_info` VARCHAR(100) COMMENT '快照：几排几座';
INSERT INTO `seat` (`show_id`, `row_num`, `col_num`, `price`, `status`) VALUES
(1, 5, 2, 59.00, 0),
(1, 5, 3, 59.00, 0),
(1, 5, 4, 59.00, 0);
INSERT INTO `seat` (`show_id`, `row_num`, `col_num`, `price`, `status`) VALUES
(1, 6, 1, 59.00, 0), (1, 6, 2, 59.00, 0), (1, 6, 3, 59.00, 0), (1, 6, 4, 59.00, 0),
(1, 6, 5, 59.00, 0), (1, 6, 6, 59.00, 0), (1, 6, 7, 59.00, 0), (1, 6, 8, 59.00, 0),
(1, 7, 1, 59.00, 0), (1, 7, 2, 59.00, 0), (1, 7, 3, 59.00, 0), (1, 7, 4, 59.00, 0),
(1, 7, 5, 59.00, 0), (1, 7, 6, 59.00, 0), (1, 7, 7, 59.00, 0), (1, 7, 8, 59.00, 0);
select * from seat;
select * from show_session;
select * from event;
select * from venue;
-- 插入 1 个测试影院
INSERT INTO `venue` (`venue_id`, `type`, `name`, `city`, `address`, `brand`, `min_price`, `distance`, `tags`, `rating`, `fans_count`, `is_recommended_brand`, `is_recommended_venue`, `image_url`)
VALUES ('V_001', 'cinema', '万达影城 (CBD万达广场店)', '全国', '建国路93号万达广场', '万达影城', 39.90, '1.2km', '["退票", "改签", "IMAX"]', '98%', '1.2万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png');

-- 插入 2 个测试活动（1个演唱会，1个电影）
INSERT INTO `event` (`event_id`, `venue_id`, `show_sessiontitle`, `category`, `cover_image`, `description`, `city`, `venue_name`, `start_time`, `min_price`, `original_price`, `tags`, `score`, `duration`)
VALUES 
('E001', 'V_002', '【周杰伦】2026嘉年华世界巡回演唱会', 'Concert', 'https://img.alicdn.com/bao/uploaded/i1/2251059038/O1CN01Lw6yD62GdSg2E2n4H_!!2251059038.jpg', '周杰伦巡演', '全国', '体育场', '2026.10.01 19:30', 599.00, NULL, '["即将开票", "巨星"]', NULL, '150分钟'),
('E002', 'V_001', '流浪地球3', 'Movie', 'https://img.alicdn.com/bao/uploaded/i4/2251059038/O1CN01W2Yw6J2GdSg4lB1dM_!!2251059038.jpg', '科幻巨制', '全国', '万达影城', '2026.02.12', 45.00, 60.00, '["预售中"]', '9.8', '140分钟');
INSERT INTO `show_session` (`event_id`, `show_time`, `hall_name`, `available_stock`, `price`, `vip_price`, `lang_version`)
VALUES ('E_001', '2026-10-01 19:30:00', '内场VIP区', 500, 599.00, 500.00, '原声现场');
-- 给 show_id = 1 随便插入几个可售座位 (status = 0)
INSERT INTO `seat` (`show_id`, `row_num`, `col_num`, `price`, `status`) VALUES 
(1, 1, 1, 599.00, 0),
(1, 1, 2, 599.00, 0),
(1, 2, 1, 599.00, 0),
(1, 2, 2, 599.00, 0);