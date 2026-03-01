# Spring Boot CRUD（JDK8 + MySQL5.7）

这是一个基于 **JDK 1.8**、**MySQL 5.7** 的 Spring Boot 增删改查示例。

## 1. Maven 项目结构

```text
springboot-crud-jdk8-mysql57
├── pom.xml
├── src
│   ├── main
│   │   ├── java/com/example/crud
│   │   │   ├── CrudApplication.java
│   │   │   ├── controller/UserController.java
│   │   │   ├── entity/User.java
│   │   │   ├── repository/UserRepository.java
│   │   │   └── service/UserService.java
│   │   └── resources
│   │       ├── application.yml
│   │       └── schema.sql
│   └── test
│       └── java/com/example/crud/CrudApplicationTests.java
```

## 2. 建表 SQL（MySQL 5.7）

SQL 文件路径：`src/main/resources/schema.sql`

```sql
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
```

## 3. 接口说明（CRUD）

- `GET /api/users`：查询全部用户
- `GET /api/users/{id}`：根据 ID 查询用户
- `POST /api/users`：新增用户
- `PUT /api/users/{id}`：更新用户
- `DELETE /api/users/{id}`：删除用户

### POST / PUT 请求体示例

```json
{
  "username": "tom",
  "email": "tom@example.com",
  "phone": "13800000003"
}
```

## 4. 启动前配置

请根据你的环境修改 `src/main/resources/application.yml`：

- `spring.datasource.url`
- `spring.datasource.username`
- `spring.datasource.password`

## 5. 启动命令

```bash
mvn clean spring-boot:run
```

## 6. 打包命令

```bash
mvn clean package
```
