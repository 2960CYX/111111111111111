-- ----------------------------
-- SQL 2: 创建博客数据表
-- 请在 ruoyi_blog 数据库下执行
-- ----------------------------
USE `my_blog_db`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 1. 博客分类表 (树表)
-- ----------------------------
DROP TABLE IF EXISTS `blog_category`;
CREATE TABLE `blog_category` (
  `category_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `parent_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '父分类ID',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '分类名称',
  `slug` varchar(100) NOT NULL DEFAULT '' COMMENT 'URL别名',
  `order_num` int(4) NOT NULL DEFAULT '0' COMMENT '显示顺序',
  `del_flag` char(1) NOT NULL DEFAULT '0' COMMENT '删除标志 (0=正常, 2=删除)',
  `create_by` varchar(64) NOT NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) NOT NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `uk_category_slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='博客-分类表';

-- ----------------------------
-- 2. 博客标签表
-- ----------------------------
DROP TABLE IF EXISTS `blog_tag`;
CREATE TABLE `blog_tag` (
  `tag_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '标签ID',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '标签名称',
  `slug` varchar(100) NOT NULL DEFAULT '' COMMENT 'URL别名',
  `del_flag` char(1) NOT NULL DEFAULT '0' COMMENT '删除标志 (0=正常, 2=删除)',
  `create_by` varchar(64) NOT NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) NOT NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`tag_id`),
  UNIQUE KEY `uk_tag_name` (`name`),
  UNIQUE KEY `uk_tag_slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='博客-标签表';

-- ----------------------------
-- 3. 博客文章表 (核心)
-- ----------------------------
DROP TABLE IF EXISTS `blog_article`;
CREATE TABLE `blog_article` (
  `article_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '文章ID',
  `user_id` bigint(20) NOT NULL COMMENT '作者ID (关联sys_user)',
  `category_id` bigint(20) NOT NULL COMMENT '分类ID (关联blog_category)',
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '文章标题',
  `slug` varchar(255) NOT NULL DEFAULT '' COMMENT 'URL别名',
  `summary` varchar(500) DEFAULT '' COMMENT '文章摘要',
  `cover_image` varchar(255) DEFAULT '' COMMENT '封面图URL',
  `content` longtext NOT NULL COMMENT '文章内容 (Markdown或HTML)',
  `status` char(1) NOT NULL DEFAULT '0' COMMENT '状态 (0=草稿, 1=已发布, 2=私密)',
  `is_top` char(1) NOT NULL DEFAULT '0' COMMENT '是否置顶 (0=否, 1=是)',
  `is_commentable` char(1) NOT NULL DEFAULT '1' COMMENT '是否允许评论 (0=否, 1=是)',
  `view_count` int(11) NOT NULL DEFAULT '0' COMMENT '浏览量',
  `like_count` int(11) NOT NULL DEFAULT '0' COMMENT '点赞量',
  `publish_time` datetime DEFAULT NULL COMMENT '发布时间 (可用于定时发布)',
  `del_flag` char(1) NOT NULL DEFAULT '0' COMMENT '删除标志 (0=正常, 2=删除)',
  `create_by` varchar(64) NOT NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) NOT NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`article_id`),
  UNIQUE KEY `uk_article_slug` (`slug`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_category_id` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='博客-文章表';

-- ----------------------------
-- 4. 文章标签关联表 (多对多)
-- ----------------------------
DROP TABLE IF EXISTS `blog_article_tag`;
CREATE TABLE `blog_article_tag` (
  `article_id` bigint(20) NOT NULL COMMENT '文章ID',
  `tag_id` bigint(20) NOT NULL COMMENT '标签ID',
  PRIMARY KEY (`article_id`, `tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='博客-文章标签关联表';

-- ----------------------------
-- 5. 博客评论表
-- ----------------------------
DROP TABLE IF EXISTS `blog_comment`;
CREATE TABLE `blog_comment` (
  `comment_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  `article_id` bigint(20) NOT NULL COMMENT '文章ID',
  `parent_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '父评论ID (用于评论回复)',
  `user_id` bigint(20) DEFAULT NULL COMMENT '用户ID (关联sys_user, 可为空)',
  `nickname` varchar(100) NOT NULL DEFAULT '' COMMENT '访客昵称 (未登录时)',
  `email` varchar(100) DEFAULT '' COMMENT '访客邮箱 (用于 Gravatar 头像)',
  `website` varchar(255) DEFAULT '' COMMENT '访客网站',
  `content` text NOT NULL COMMENT '评论内容',
  `status` char(1) NOT NULL DEFAULT '0' COMMENT '状态 (0=待审核, 1=已批准)',
  `ip_address` varchar(50) DEFAULT '' COMMENT 'IP地址',
  `del_flag` char(1) NOT NULL DEFAULT '0' COMMENT '删除标志 (0=正常, 2=删除)',
  `create_by` varchar(64) NOT NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) NOT NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`comment_id`),
  KEY `idx_article_id` (`article_id`),
  KEY `idx_parent_id` (`parent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='博客-评论表';

SET FOREIGN_KEY_CHECKS = 1;