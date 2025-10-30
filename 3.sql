-- ----------------------------
-- SQL 3: 插入博客系统测试数据
-- 请在已执行 SQL 2 (创建表) 的 ruoyi_blog (或 my_blog_db) 数据库下执行
-- 注意: 
-- 1.  user_id 使用了 RuoYi 系统中可能存在的默认管理员ID (如 1)，请根据实际情况修改。
-- 2.  生成时间使用 CURRENT_TIMESTAMP 或具体时间。
-- 3.  请确保 sys_user 表中存在对应的 user_id，否则外键约束会失败。
-- 4.  这里假设 RuoYi 管理员用户 ID 为 1，用户名为 admin。请根据你的实际用户表数据调整。
-- ----------------------------

-- 使用数据库 (请替换为你的实际数据库名)
USE `my_blog_db`;

-- ----------------------------
-- 1. 插入博客分类测试数据
-- ----------------------------
INSERT INTO `blog_category` (`category_id`, `parent_id`, `name`, `slug`, `order_num`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES
(1, 0, '技术分享', 'tech', 1, '0', 'admin', CURRENT_TIMESTAMP, 'admin', CURRENT_TIMESTAMP, '技术相关的文章'),
(2, 0, '生活随笔', 'life', 2, '0', 'admin', CURRENT_TIMESTAMP, 'admin', CURRENT_TIMESTAMP, '生活感悟和日常记录'),
(3, 1, 'Java', 'java', 1, '0', 'admin', CURRENT_TIMESTAMP, 'admin', CURRENT_TIMESTAMP, 'Java 技术'),
(4, 1, '前端开发', 'frontend', 2, '0', 'admin', CURRENT_TIMESTAMP, 'admin', CURRENT_TIMESTAMP, '前端技术'),
(5, 2, '旅行见闻', 'travel', 1, '0', 'admin', CURRENT_TIMESTAMP, 'admin', CURRENT_TIMESTAMP, '旅行相关的文章');

-- ----------------------------
-- 2. 插入博客标签测试数据
-- ----------------------------
INSERT INTO `blog_tag` (`tag_id`, `name`, `slug`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES
(1, 'Spring Boot', 'spring-boot', '0', 'admin', CURRENT_TIMESTAMP, 'admin', CURRENT_TIMESTAMP, 'Spring Boot 框架'),
(2, 'Vue.js', 'vuejs', '0', 'admin', CURRENT_TIMESTAMP, 'admin', CURRENT_TIMESTAMP, 'Vue.js 框架'),
(3, 'RuoYi', 'ruoyi', '0', 'admin', CURRENT_TIMESTAMP, 'admin', CURRENT_TIMESTAMP, 'RuoYi 快速开发平台'),
(4, 'Maven', 'maven', '0', 'admin', CURRENT_TIMESTAMP, 'admin', CURRENT_TIMESTAMP, 'Maven 构建工具'),
(5, '数据库', 'database', '0', 'admin', CURRENT_TIMESTAMP, 'admin', CURRENT_TIMESTAMP, '数据库相关'),
(6, '个人成长', 'growth', '0', 'admin', CURRENT_TIMESTAMP, 'admin', CURRENT_TIMESTAMP, '个人成长感悟'),
(7, '美食', 'food', '0', 'admin', CURRENT_TIMESTAMP, 'admin', CURRENT_TIMESTAMP, '美食分享'),
(8, '摄影', 'photography', '0', 'admin', CURRENT_TIMESTAMP, 'admin', CURRENT_TIMESTAMP, '摄影作品');

-- ----------------------------
-- 3. 插入博客文章测试数据
-- 注意: user_id 1 假设为 RuoYi 默认管理员 ID，请根据实际情况修改
-- ----------------------------
INSERT INTO `blog_article` (`article_id`, `user_id`, `category_id`, `title`, `slug`, `summary`, `cover_image`, `content`, `status`, `is_top`, `is_commentable`, `view_count`, `like_count`, `publish_time`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES
(1, 1, 3, '深入理解 Spring Boot 自动配置原理', 'understanding-spring-boot-auto-configuration', '本文将深入探讨 Spring Boot 自动配置的实现机制和原理。', 'https://example.com/images/spring-boot-auto-config.jpg', '# Spring Boot 自动配置\n\nSpring Boot 的自动配置是其核心特性之一，它利用了 Spring Framework 的条件化配置功能。\n\n## 核心注解\n- `@SpringBootApplication`\n- `@EnableAutoConfiguration`\n\n### 实现原理\n... (此处省略详细内容) ...', '1', '1', '1', 1234, 56, '2025-10-25 10:00:00', '0', 'admin', '2025-10-25 10:00:00', 'admin', '2025-10-25 10:00:00', '技术分享文章'),
(2, 1, 4, 'Vue 3 Composition API 实战指南', 'vue3-composition-api-practice', '实战讲解 Vue 3 的 Composition API 如何简化组件逻辑。', 'https://example.com/images/vue3-composition.jpg', '# Vue 3 Composition API\n\nComposition API 是 Vue 3 引入的新特性，旨在解决 Options API 在大型项目中逻辑组织困难的问题。\n\n## 基本用法\n- `setup()` 函数\n- `ref` 和 `reactive`\n\n### 实战示例\n... (此处省略详细内容) ...', '1', '0', '1', 987, 34, '2025-10-26 14:30:00', '0', 'admin', '2025-10-26 14:30:00', 'admin', '2025-10-26 14:30:00', '前端开发文章'),
(3, 1, 2, '我的毕业旅行 - 桂林山水甲天下', 'my-graduation-trip-guilin', '记录了我的毕业旅行，感受桂林山水的独特魅力。', 'https://example.com/images/guilin-travel.jpg', '# 桂林之旅\n\n终于毕业了！带着对未来的憧憬，我和朋友们踏上了期待已久的桂林之旅。\n\n## 第一天\n- 抵达桂林，入住酒店\n- 漓江夜游\n\n## 第二天\n- 阳朔西街漫步\n- 骑行十里画廊\n\n... (此处省略详细内容) ...', '1', '0', '1', 543, 21, '2025-10-27 18:15:00', '0', 'admin', '2025-10-27 18:15:00', 'admin', '2025-10-27 18:15:00', '生活随笔文章'),
(4, 1, 3, 'Maven 多模块项目最佳实践', 'maven-multi-module-best-practices', '分享在大型项目中使用 Maven 多模块进行依赖管理和构建的实践经验。', 'https://example.com/images/maven-multi-module.jpg', '# Maven 多模块项目\n\n在大型 Java 项目中，将项目拆分为多个模块是常见的做法，Maven 提供了强大的多模块支持。\n\n## 项目结构\n- `parent-pom`\n- `module-api`\n- `module-service`\n\n### 配置要点\n- `pom.xml` 继承关系\n- 依赖管理\n\n... (此处省略详细内容) ...', '0', '0', '1', 0, 0, NULL, '0', 'admin', '2025-10-28 09:00:00', 'admin', '2025-10-28 09:00:00', '草稿 - 技术文章'),
(5, 1, 5, '桂林美食探索：米粉、啤酒鱼与油茶', 'guilin-food-exploration', '桂林不仅有山水，美食同样令人难忘。', 'https://example.com/images/guilin-food.jpg', '# 桂林美食\n\n桂林的美食文化源远流长，最具代表性的当属桂林米粉。\n\n## 必尝美食\n- 桂林米粉\n- 阳朔啤酒鱼\n- 油茶\n\n... (此处省略详细内容) ...', '1', '0', '0', 432, 18, '2025-10-28 12:00:00', '0', 'admin', '2025-10-28 12:00:00', 'admin', '2025-10-28 12:00:00', '生活随笔文章，不允许评论');

-- ----------------------------
-- 4. 插入文章标签关联测试数据
-- ----------------------------
INSERT INTO `blog_article_tag` (`article_id`, `tag_id`) VALUES
(1, 1), -- 深入理解 Spring Boot 自动配置 -> Spring Boot
(1, 3), -- 深入理解 Spring Boot 自动配置 -> RuoYi
(2, 2), -- Vue 3 Composition API 实战指南 -> Vue.js
(2, 3), -- Vue 3 Composition API 实战指南 -> RuoYi
(3, 6), -- 我的毕业旅行 - 桂林山水甲天下 -> 个人成长
(3, 8), -- 我的毕业旅行 - 桂林山水甲天下 -> 摄影
(5, 7); -- 桂林美食探索：米粉、啤酒鱼与油茶 -> 美食

-- ----------------------------
-- 5. 插入博客评论测试数据
-- 注意: user_id 1 假设为 RuoYi 默认管理员 ID，访客评论使用 nickname
-- ----------------------------
INSERT INTO `blog_comment` (`comment_id`, `article_id`, `parent_id`, `user_id`, `nickname`, `email`, `website`, `content`, `status`, `ip_address`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES
(1, 1, 0, NULL, '张三', 'zhangsan@example.com', 'http://zhangsan.com', '写得真好，受益匪浅！', '1', '192.168.1.100', '0', '张三', '2025-10-25 11:00:00', '张三', '2025-10-25 11:00:00', '对 Spring Boot 文章的评论'),
(2, 1, 1, 1, '', '', '', '谢谢张三的认可！', '1', '127.0.0.1', '0', 'admin', '2025-10-25 11:05:00', 'admin', '2025-10-25 11:05:00', '作者回复张三'),
(3, 1, 0, NULL, '李四', 'lisi@example.com', '', '请问能详细讲讲 starter 的原理吗？', '1', '192.168.1.101', '0', '李四', '2025-10-25 12:30:00', '李四', '2025-10-25 12:30:00', '对 Spring Boot 文章的评论'),
(4, 2, 0, NULL, '王五', 'wangwu@example.com', '', 'Vue 3 的 Composition API 确实比 Options API 清晰多了。', '1', '192.168.1.102', '0', '王五', '2025-10-26 15:00:00', '王五', '2025-10-26 15:00:00', '对 Vue 3 文章的评论'),
(5, 3, 0, NULL, '赵六', 'zhaoliu@example.com', '', '桂林的风景真的很美，羡慕你的旅行！', '1', '192.168.1.103', '0', '赵六', '2025-10-27 19:00:00', '赵六', '2025-10-27 19:00:00', '对桂林旅行文章的评论'),
(6, 3, 5, 1, '', '', '', '谢谢赵六！确实不虚此行。', '1', '127.0.0.1', '0', 'admin', '2025-10-27 19:05:00', 'admin', '2025-10-27 19:05:00', '作者回复赵六');
