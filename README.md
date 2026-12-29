# IDEA MyBatis-Plus 逆向生成工具

[下载 v1.0.0 安装包](https://github.com/LeoZhangDev/idea-mybatis-plus-generator/releases/download/v1.0.0/IDEA-MyBatisPlus-Generator.zip)

## 在另一台电脑上安装

把整个 IDEA-MyBatisPlus-Generator.zip 复制到目标电脑，解压到普通文件夹。请先解压再运行，勿将 ZIP 导入 IDEA 插件管理器。

本工具是 IDEA 数据库扩展脚本。目标电脑需支持 Database 和 Scripted Extensions。先启动一次 IDEA，在 Database 窗口配置 MySQL 连接并展开表列表。安装包不包含数据库连接或密码，脚本直接读取 IDEA 已加载的表结构。

### Windows 自动安装

1. 保持 Install.cmd 与 Generate MyBatis Plus.groovy 在同一文件夹，双击 Install.cmd。
2. 查看列出的 IDEA 配置目录，按正在使用的版本输入对应序号并回车。例如目标版本在第 2 行，就输入 2。直接回车可取消。
3. 显示 Installed 表示安装成功，Already installed 表示已安装相同版本。若没有列出目标版本，按下方步骤手动安装。
4. 回到 IDEA，右键一张表，打开「工具 → 脚本扩展（Scripted Extensions）」。看到 Generate MyBatis Plus 即可使用。若菜单未刷新，重启 IDEA。

安装器只扫描当前 Windows 用户默认配置中已有的数据库脚本目录。遇到内容不同的同名脚本会停止，请先将旧脚本备份到扩展目录外，再手动更新。

### 手动安装（Windows、macOS、Linux 或自定义配置目录）

1. 在 Database 窗口右键一张表，进入「工具 → 脚本扩展」，选择打开脚本目录的菜单项。不同版本的菜单名称可能略有差异。
2. 将解压出的 Generate MyBatis Plus.groovy 复制到 Generate POJOs.groovy 旁边，保留原有文件。
3. 重新打开脚本扩展菜单检查。若没有脚本扩展入口，请确认该版本支持数据库工具及 Groovy 脚本，并已启用相应功能。

Windows 默认目录示例（将 2023.1 替换为本机配置目录中的版本号）：

`%APPDATA%\JetBrains\IntelliJIdea2023.1\extensions\com.intellij.database\schema`

切换 IDEA 版本时，若新版本未迁移该脚本，请重新选择对应版本安装。卸载时仅移除脚本目录中的 Generate MyBatis Plus.groovy。

## 生成代码

脚本基于 IDEA 2023.1.7 编写，面向 MySQL、Java 17、Spring Boot、Jackson 和 MyBatis-Plus 3.5.12。其他 IDEA 版本建议先用一张新表验证。

1. 在 Database 窗口刷新数据库，选中一张或多张表。
2. 右键选择「工具 → 脚本扩展 → Generate MyBatis Plus」。
3. 选择目标项目已有的基础包目录，例如 `src/main/java/com/example/demo`。脚本由此推导包名 `com.example.demo`，请勿再点进 entity。
4. 按项目依赖勾选 Lombok 和 Swagger，可单选、同时勾选或全部关闭。两项默认关闭，本次所有表共用该设置。取消或关闭选项窗口不会写入文件。
5. 查看结果弹窗。以 sys_user 表为例，脚本会在基础包下生成以下四个 Java 文件，并在资源目录中生成一个 XML 文件。

- entity/SysUser.java
- mapper/SysUserMapper.java
- service/SysUserService.java
- service/impl/SysUserServiceImpl.java
- src/main/resources/mapper/SysUserMapper.xml

常用 CRUD 由 BaseMapper 和 IService 提供，XML 包含 BaseResultMap。

## 跳过原因与配置

- 任一目标文件已存在时整表跳过。若发生磁盘写入错误，请检查是否已有部分文件生成。
- 只支持单列主键，非自增主键由调用方提供。若提示缺少主键，请先刷新表结构。
- 表名和列名支持英文字母、数字、下划线。默认保留表前缀。需要去掉 sys_ 时，把已安装脚本顶部的 `def prefix = ''` 改为 `def prefix = 'sys_'`。
- tinyint 映射为 Integer，JSON 映射为 String。请按业务需要检查字段类型和敏感字段的序列化注解。

## 可选依赖

Lombok 使用 @Getter 和 @Setter 代替显式方法。请启用注解处理。
Swagger 3 使用 OpenAPI 的 @Schema 标注实体和字段，优先取表注释和列注释，空注释回退到原始名称。仅生成注解，不安装文档页面。
如果项目已通过其他依赖引入对应注解，无需重复添加。否则按勾选项将相应片段放入 pom.xml 的 dependencies 中，再重新加载 Maven。

```xml
<dependency>
    <groupId>org.projectlombok</groupId>
    <artifactId>lombok</artifactId>
    <version>1.18.38</version>
    <optional>true</optional>
</dependency>

<dependency>
    <groupId>io.swagger.core.v3</groupId>
    <artifactId>swagger-annotations-jakarta</artifactId>
    <version>2.2.25</version>
</dependency>
```

## 开源许可

本项目采用 [MIT 许可证](LICENSE)。

