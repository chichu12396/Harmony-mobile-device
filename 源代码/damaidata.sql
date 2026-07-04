-- 北京：高端音乐厅
INSERT INTO `venue` (`venue_id`, `type`, `name`, `city`, `address`, `brand`, `min_price`, `distance`, `tags`, `rating`, `fans_count`, `is_recommended_brand`, `is_recommended_venue`, `image_url`)
VALUES ('V_002', 'venue', '国家大剧院', '北京', '西长安街2号', '国家大剧院', 180.00, '5.6km', '["寄存", "Wi-Fi", "精品歌剧"]', '99%', '5.8万', 1, 1, 'https://gw.alicdn.com/tfs/TB1L.69eRj85u4jSZFNXXaX9pXa-100-100.png');

-- 上海：现代艺术中心
INSERT INTO `venue` (`venue_id`, `type`, `name`, `city`, `address`, `brand`, `min_price`, `distance`, `tags`, `rating`, `fans_count`, `is_recommended_brand`, `is_recommended_venue`, `image_url`)
VALUES ('V_003', 'venue', '上海大剧院', '上海', '人民大道300号', '保利剧院', 120.00, '2.1km', '["地下车库", "语音导览"]', '97%', '3.5万', 1, 1, 'https://gw.alicdn.com/tfs/TB1.69eRj85u4jSZFNXXaX9pXa-100-100.png');
-- 深圳：地标性体育场馆
INSERT INTO `venue` (`venue_id`, `type`, `name`, `city`, `address`, `brand`, `min_price`, `distance`, `tags`, `rating`, `fans_count`, `is_recommended_brand`, `is_recommended_venue`, `image_url`)
VALUES ('V_004', 'venue', '深圳湾体育中心“春茧”', '深圳', '滨海大道3001号', '深圳湾体育', 299.00, '8.2km', '["演唱会", "体育赛事", "交通便利"]', '95%', '8.9万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png');

-- 广州：大型演唱会场地
INSERT INTO `venue` (`venue_id`, `type`, `name`, `city`, `address`, `brand`, `min_price`, `distance`, `tags`, `rating`, `fans_count`, `is_recommended_brand`, `is_recommended_venue`, `image_url`)
VALUES ('V_005', 'venue', '广州奥体中心体育场', '广州', '黄村路段', '广州奥体', 199.00, '15.4km', '["大型演唱会", "充足车位"]', '92%', '4.2万', 0, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png');
-- 成都：潮流影城
INSERT INTO `venue` (`venue_id`, `type`, `name`, `city`, `address`, `brand`, `min_price`, `distance`, `tags`, `rating`, `fans_count`, `is_recommended_brand`, `is_recommended_venue`, `image_url`)
VALUES ('V_006', 'cinema', '成都太古里百丽宫影城', '成都', '中纱帽街8号', '百丽宫', 45.00, '0.8km', '["杜比全景声", "情侣座", "退票"]', '96%', '2.1万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png');

-- 杭州：科技感影城
INSERT INTO `venue` (`venue_id`, `type`, `name`, `city`, `address`, `brand`, `min_price`, `distance`, `tags`, `rating`, `fans_count`, `is_recommended_brand`, `is_recommended_venue`, `image_url`)
VALUES ('V_007', 'cinema', '杭州嘉里中心百老汇影城', '杭州', '延安路385号', '百老汇', 42.50, '1.5km', '["4K放映", "会员折扣"]', '94%', '1.8万', 0, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png');

-- ================= 北京 (BJ) =================
INSERT INTO `venue` (`venue_id`, `type`, `name`, `city`, `address`, `brand`, `min_price`, `distance`, `tags`, `rating`, `fans_count`, `is_recommended_brand`, `is_recommended_venue`, `image_url`) VALUES 

('V_008', 'venue', '北京工人体育场', '北京', '工体北路', '工体', 299.0, '4.2km', '["演唱会", "体育赛事"]', '95%', '8.9万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_009', 'venue', '北京保利剧院', '北京', '东三环南路', '保利剧院', 150.0, '3.5km', '["话剧", "艺术"]', '94%', '2.1万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_010', 'cinema', '首都电影院 (西单店)', '北京', '西单北大街120号', '首都电影院', 35.0, '2.1km', '["IMAX", "会员价"]', '96%', '1.5万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_011', 'cinema', '百老汇影城 (东方新天地店)', '北京', '东长安街1号', '百老汇', 45.0, '1.2km', '["杜比全景声"]', '97%', '2.2万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png');

-- ================= 上海 (SH) =================
INSERT INTO `venue` (`venue_id`, `type`, `name`, `city`, `address`, `brand`, `min_price`, `distance`, `tags`, `rating`, `fans_count`, `is_recommended_brand`, `is_recommended_venue`, `image_url`) VALUES 
('V_028', 'venue', '梅赛德斯-奔驰文化中心', '上海', '世博大道1200号', '奔驰中心', 380.0, '3.2km', '["大型演唱会"]', '98%', '12万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_012', 'venue', '上海话剧艺术中心', '上海', '安福路288号', '话剧中心', 150.0, '1.8km', '["沉浸式", "戏剧"]', '97%', '2.8万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_013', 'venue', '东方艺术中心', '上海', '丁香路425号', '东方艺术', 120.0, '4.0km', '["交响乐", "精品"]', '96%', '4.5万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_014', 'cinema', '百老汇影城 (大宁店)', '上海', '万荣路777号', '百老汇', 42.0, '5.5km', '["音效卓越"]', '95%', '1.2万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_015', 'cinema', 'SFC上影影城 (港汇店)', '上海', '虹桥路1号', '上影影城', 50.0, '0.9km', '["豪华厅"]', '98%', '5.0万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_016', 'cinema', '万达影城 (五角场店)', '上海', '淞沪路77号', '万达影城', 38.0, '2.5km', '["会员专属"]', '94%', '2.0万', 1, 0, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png');

-- ================= 深圳 (SZ) =================
INSERT INTO `venue` (`venue_id`, `type`, `name`, `city`, `address`, `brand`, `min_price`, `distance`, `tags`, `rating`, `fans_count`, `is_recommended_brand`, `is_recommended_venue`, `image_url`) VALUES 
('V_017', 'venue', '深圳大运中心体育馆', '深圳', '龙翔大道3001号', '大运中心', 250.0, '12.1km', '["演唱会"]', '94%', '6.5万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_018', 'venue', '深圳保利剧院', '深圳', '后海中心区', '保利剧院', 160.0, '2.5km', '["音乐剧"]', '96%', '3.1万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_019', 'venue', '深圳音乐厅', '深圳', '福中一路2001号', '深圳音乐厅', 100.0, '0.5km', '["古典乐"]', '98%', '1.8万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_020', 'cinema', '万象影城 (深圳湾店)', '深圳', '科苑南路', '万象影城', 48.0, '3.0km', '["激光放映"]', '98%', '2.0万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_021', 'cinema', 'CineSky影城 (罗湖店)', '深圳', '深南东路', 'CineSky', 35.0, '1.5km', '["巨幕"]', '92%', '0.8万', 1, 0, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_022', 'cinema', '金逸影城 (中心城店)', '深圳', '福华路', '金逸影城', 38.0, '0.5km', '["交通便利"]', '93%', '1.5万', 0, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png');

-- ================= 成都 (CD) =================
INSERT INTO `venue` (`venue_id`, `type`, `name`, `city`, `address`, `brand`, `min_price`, `distance`, `tags`, `rating`, `fans_count`, `is_recommended_brand`, `is_recommended_venue`, `image_url`) VALUES 
('V_023', 'venue', '成都东郊记忆演艺中心', '成都', '建设南支路4号', '东郊记忆', 120.0, '4.5km', '["音乐节"]', '93%', '4.5万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_024', 'venue', '成都城市音乐厅', '成都', '一环路南一段', '城市音乐厅', 200.0, '2.2km', '["交响乐"]', '97%', '2.5万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_025', 'venue', '四川大剧院', '成都', '人民西路6号', '四川大剧院', 180.0, '1.1km', '["舞蹈舞剧"]', '95%', '2.0万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_026', 'cinema', '峨影1958影城', '成都', '清江中路59号', '峨影', 32.0, '3.5km', '["复古"]', '92%', '3.0万', 0, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png'),
('V_027', 'cinema', '太平洋影城 (春熙店)', '成都', '春熙路', '太平洋影城', 40.0, '0.2km', '["核心商圈"]', '96%', '4.0万', 1, 1, 'https://gw.alicdn.com/tfs/TB1Vui_u1uSBuNjSsziXXbq8pXa-100-100.png');


-- ================= 北京 (BJ) =================seat
INSERT INTO `event` (`event_id`, `venue_id`, `title`, `category`, `cover_image`, `description`, `city`, `venue_name`, `start_time`, `min_price`, `tags`) VALUES 
('E003', 'V_002', '陈奕迅演唱会', 'Concert', 'url', 'Eason经典曲目', '北京', '国家大剧院', '2026.11.01 19:30', 680.0, '["热门"]'),
('E004', 'V_002', '话剧《茶馆》', 'Drama', 'url', '老舍经典', '北京', '国家大剧院', '2026.11.05 19:30', 280.0, '["经典"]'),
('E005', 'V_010', '《流浪地球3》', 'Movie', 'url', '科幻大片', '北京', '首都电影院', '2026.11.10 14:00', 45.0, '["电影"]'),
('E006', 'V_008', 'CBA季后赛', 'Sports', 'url', '热血篮球', '北京', '北京工人体育场', '2026.11.15 19:30', 120.0, '["体育"]'),
('E007', 'V_002', '北京国际音乐节', 'MusicFest', 'url', '户外狂欢', '北京', '国家大剧院', '2026.11.20 13:00', 300.0, '["音乐节"]'),
('E008', 'V_002', '经典舞剧《天鹅湖》', 'Dance', 'url', '绝美芭蕾', '北京', '国家大剧院', '2026.11.25 19:30', 200.0, '["舞蹈"]'),
('E009', 'V_008', '故宫文物修复展', 'Exhibition', 'url', '历史沉淀', '北京', '北京工人体育场', '2026.12.01 10:00', 50.0, '["展览"]'),
('E010', 'V_002', '单口喜剧专场', 'TalkShow', 'url', '解压必备', '北京', '国家大剧院', '2026.12.05 20:00', 150.0, '["脱口秀"]'),
('E011', 'V_002', '德云社相声晚场', 'Crosstalk', 'url', '传统艺术', '北京', '国家大剧院', '2026.12.10 19:30', 180.0, '["相声"]');

-- ================= 上海 (SH) =================
INSERT INTO `event` (`event_id`, `venue_id`, `title`, `category`, `cover_image`, `description`, `city`, `venue_name`, `start_time`, `min_price`, `tags`) VALUES 
('E012', 'V_003', '周杰伦演唱会-上海站', 'Concert', 'url', '天王归来', '上海', '上海大剧院', '2026.11.01 19:30', 880.0, '["热门"]'),
('E013', 'V_012', '沉浸式话剧《不眠之夜》', 'Drama', 'url', '上海必看', '上海', '上海话剧艺术中心', '2026.11.05 19:30', 500.0, '["经典"]'),
('E014', 'V_014', '好莱坞大片联映', 'Movie', 'url', '视听盛宴', '上海', '百老汇影城', '2026.11.10 14:00', 60.0, '["电影"]'),
('E015', 'V_028', 'F1上海大奖赛', 'Sports', 'url', '极速挑战', '上海', '奔驰中心', '2026.11.15 19:30', 500.0, '["体育"]'),
('E016', 'V_003', '草莓音乐节', 'MusicFest', 'url', '年轻人的派对', '上海', '上海大剧院', '2026.11.20 13:00', 350.0, '["音乐节"]'),
('E017', 'V_013', '民族舞剧《朱鹮》', 'Dance', 'url', '唯美展现', '上海', '东方艺术中心', '2026.11.25 19:30', 250.0, '["舞蹈"]'),
('E018', 'V_013', '当代艺术博览会', 'Exhibition', 'url', '时尚潮流', '上海', '东方艺术中心', '2026.12.01 10:00', 80.0, '["展览"]'),
('E019', 'V_012', '笑果脱口秀', 'TalkShow', 'url', '段子不断', '上海', '话剧中心', '2026.12.05 20:00', 200.0, '["脱口秀"]'),
('E020', 'V_028', '精品相声专场', 'Crosstalk', 'url', '南北汇聚', '上海', '梅赛德斯-奔驰文化中心', '2026.12.10 19:30', 120.0, '["相声"]');

-- ================= 深圳 (SZ) =================
INSERT INTO `event` (`event_id`, `venue_id`, `title`, `category`, `cover_image`, `description`, `city`, `venue_name`, `start_time`, `min_price`, `tags`) VALUES 
('E021', 'V_004', '五月天演唱会-深圳站', 'Concert', 'url', '青春回忆', '深圳', '深圳湾体育中心“春茧”', '2026.11.01 19:30', 700.0, '["热门"]'),
('E022', 'V_018', '百老汇音乐剧《猫》', 'Drama', 'url', '经典再现', '深圳', '保利剧院', '2026.11.05 19:30', 380.0, '["经典"]'),
('E023', 'V_020', '院线大片抢先看', 'Movie', 'url', '周末放松', '深圳', '万象影城', '2026.11.10 14:00', 50.0, '["电影"]'),
('E024', 'V_017', '职业排球联赛', 'Sports', 'url', '力与美', '深圳', '大运中心', '2026.11.15 19:30', 80.0, '["体育"]'),
('E025', 'V_004', '海边音乐节', 'MusicFest', 'url', '夏日激情', '深圳', '深圳湾体育中心“春茧”', '2026.11.20 13:00', 280.0, '["音乐节"]'),
('E026', 'V_019', '现代舞剧《深渊》', 'Dance', 'url', '创意之作', '深圳', '深圳音乐厅', '2026.11.25 19:30', 180.0, '["舞蹈"]'),
('E027', 'V_017', '高科技数码展', 'Exhibition', 'url', '探索未来', '深圳', '深圳大运中心体育馆', '2026.12.01 10:00', 60.0, '["展览"]'),
('E028', 'V_004', '脱口秀线下录制', 'TalkShow', 'url', '爆笑现场', '深圳', '深圳湾体育中心“春茧”', '2026.12.05 20:00', 100.0, '["脱口秀"]'),
('E029', 'V_018', '传统曲艺专场', 'Crosstalk', 'url', '国粹传承', '深圳', '保利剧院', '2026.12.10 19:30', 90.0, '["相声"]');

-- ================= 成都 (CD) =================
INSERT INTO `event` (`event_id`, `venue_id`, `title`, `category`, `cover_image`, `description`, `city`, `venue_name`, `start_time`, `min_price`, `tags`) VALUES 
('E030', 'V_023', '林俊杰演唱会-成都站', 'Concert', 'url', '行走的CD', '成都', '东郊记忆', '2026.11.01 19:30', 750.0, '["热门"]'),
('E031', 'V_025', '川剧改编话剧', 'Drama', 'url', '巴蜀特色', '成都', '四川大剧院', '2026.11.05 19:30', 150.0, '["经典"]'),
('E032', 'V_027', '科幻电影艺术展', 'Movie', 'url', '视觉盛宴', '成都', '太平洋影城', '2026.11.10 14:00', 40.0, '["电影"]'),
('E033', 'V_023', '极限运动挑战赛', 'Sports', 'url', '心跳加速', '成都', '东郊记忆', '2026.11.15 19:30', 100.0, '["体育"]'),
('E034', 'V_023', '草莓音乐节-成都', 'MusicFest', 'url', '潮流打卡', '成都', '成都东郊记忆演艺中心', '2026.11.20 13:00', 320.0, '["音乐节"]'),
('E035', 'V_025', '古典舞剧《杜甫》', 'Dance', 'url', '历史回响', '成都', '四川大剧院', '2026.11.25 19:30', 220.0, '["舞蹈"]'),
('E036', 'V_023', '文创艺术市集展', 'Exhibition', 'url', '闲适生活', '成都', '成都东郊记忆演艺中心', '2026.12.01 10:00', 30.0, '["展览"]'),
('E037', 'V_024', '巴蜀方言脱口秀', 'TalkShow', 'url', '爆笑不断', '成都', '城市音乐厅', '2026.12.05 20:00', 80.0, '["脱口秀"]'),
('E038', 'V_024', '相声名家全国巡演', 'Crosstalk', 'url', '笑语连连', '成都', '成都城市音乐厅', '2026.12.10 19:30', 110.0, '["相声"]');


-- 清空一下旧数据（如果有的话），防止主键冲突
-- TRUNCATE TABLE `show_session`;

-- ================= 第一天排片 (2026-06-01) =================
INSERT INTO `show_session` (`event_id`, `show_time`, `hall_name`, `available_stock`, `price`, `vip_price`, `lang_version`) VALUES 
('E005', '2026-06-01 10:30:00', '1号激光厅', 120, 45.00, 55.00, '国语 2D'),
('E005', '2026-06-01 14:00:00', 'IMAX巨幕厅', 200, 65.00, 85.00, '原声 IMAX 3D'),
('E005', '2026-06-01 19:30:00', '3号杜比全景声厅', 80, 50.00, 60.00, '国语 3D'),
('E005', '2026-06-01 22:15:00', 'VIP情侣厅', 40, 80.00, 80.00, '原声 2D');

-- ================= 第二天排片 (2026-06-02) =================
INSERT INTO `show_session` (`event_id`, `show_time`, `hall_name`, `available_stock`, `price`, `vip_price`, `lang_version`) VALUES 
('E005', '2026-06-02 09:00:00', '早场特惠厅', 150, 29.90, 39.90, '国语 2D'),
('E005', '2026-06-02 14:30:00', 'IMAX巨幕厅', 200, 65.00, 85.00, '原声 IMAX 3D'),
('E005', '2026-06-02 20:00:00', '4K高帧率厅', 100, 55.00, 65.00, '国语 3D');

INSERT INTO `show_session` (`event_id`, `show_time`, `hall_name`, `available_stock`, `price`, `vip_price`, `lang_version`) VALUES 
('E005', '2026-06-01 10:30:00', '1号激光厅', 120, 45.00, 55.00, '国语 2D'),
('E005', '2026-06-01 14:00:00', 'IMAX巨幕厅', 200, 65.00, 85.00, '原声 IMAX 3D'),
('E005', '2026-06-01 19:30:00', '3号杜比全景声厅', 80, 50.00, 60.00, '国语 3D'),
('E005', '2026-06-01 22:15:00', 'VIP情侣厅', 40, 80.00, 80.00, '原声 2D');

-- ================= 第二天排片 (2026-06-02) =================
INSERT INTO `show_session` (`event_id`, `show_time`, `hall_name`, `available_stock`, `price`, `vip_price`, `lang_version`) VALUES 
('E005', '2026-06-02 09:00:00', '早场特惠厅', 150, 29.90, 39.90, '国语 2D'),
('E005', '2026-06-02 14:30:00', 'IMAX巨幕厅', 200, 65.00, 85.00, '原声 IMAX 3D'),
('E005', '2026-06-02 20:00:00', '4K高帧率厅', 100, 55.00, 65.00, '国语 3D');
-- ================= 顺手给上海的电影（SH_E003: 好莱坞大片联映）排几场 =================
INSERT INTO `show_session` (`event_id`, `show_time`, `hall_name`, `available_stock`, `price`, `vip_price`, `lang_version`) VALUES 
('E014', '2026-06-01 13:00:00', '百老汇1号厅', 100, 60.00, 75.00, '英语 原声'),
('E014', '2026-06-01 18:30:00', '百老汇2号厅', 120, 60.00, 75.00, '英语 原声');

-- 把所有座位的状态重置为 0 (可售)
UPDATE `seat` SET `status` = 0;
UPDATE `seat` SET `status` = 0 WHERE seat_id > 0;seat