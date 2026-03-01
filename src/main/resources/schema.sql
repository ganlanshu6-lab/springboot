CREATE DATABASE IF NOT EXISTS demo_crud DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE demo_crud;

DROP TABLE IF EXISTS t_user;
CREATE TABLE t_user (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    username VARCHAR(50) NOT NULL COMMENT '用户名',
    email VARCHAR(100) NOT NULL COMMENT '邮箱(唯一)',
    phone VARCHAR(20) DEFAULT NULL COMMENT '手机号',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

INSERT INTO t_user(username, email, phone) VALUES
('alice', 'alice@example.com', '13800000001'),
('bob', 'bob@example.com', '13800000002');
