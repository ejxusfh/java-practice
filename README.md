# Java 练习（JDK 21 + VS Code）

这个文件夹是给你学 Java 用的，环境已经配好，里面有几个能直接跑的例子。

> 位置：`E:\deepseek\Java练习`。桌面上的「Java 练习」快捷方式指向这里（编译 Java 需要在这个目录下，避免被系统/安全软件拦截写文件）。

## 环境

- JDK 21（OpenJDK 21.0.2）：`E:\Java\jdk-21`
- 编辑器：VS Code + Extension Pack for Java（自动补全、报错提示、运行、调试、测试、Maven）
- VS Code 中文界面（重启后如仍是英文：Ctrl+Shift+P → 输入 `Configure Display Language` → 选中文 → 重启）

## 怎么打开

双击桌面的「学习工具」→ **Java 练习**（直接用 VS Code 打开工程）；
或者双击桌面「Java 练习」快捷方式打开文件夹 → 右键 → 通过 Code 打开。

## 怎么运行

1. 打开 `src\Hello.java`；
2. 点 VS Code 右上角的 **▶**（或右键 → **Run Java**）；
3. 第一次打开会启动 Java 语言服务器，等 10–30 秒（右下角有进度），之后下面终端会输出结果。

备用方式：
- 双击 `运行Hello.bat`（编译并运行 Hello.java）
- 命令行：
  ```
  cd /d E:\deepseek\Java练习\src
  java Hello.java
  ```
  （JDK 11+ 可以直接 `java 文件名.java`；也可以 `javac Hello.java` 再 `java Hello`）
- 快捷键 `Ctrl+Shift+B`：编译并运行当前打开的 Java 文件（备用任务）

## 自己写代码

1. `Ctrl+N` 新建 → 保存到 `src` 文件夹，文件名用英文，如 `Test1.java`；
2. 文件里 `public class Test1` 的类名必须和文件名完全一致；
3. 写完点 ▶ 或 `Ctrl+Shift+B` 运行。

> 先用 `src\MyPractice.java` 练手，把里面的内容改成你自己的代码。

## 三个例子

| 文件 | 学什么 |
|---|---|
| `src\Hello.java` | 输出、变量、字符串拼接 |
| `src\InputSum.java` | `Scanner` 输入、整数运算、if 判断 |
| `src\ScoreStats.java` | 数组、for-each 循环、方法、格式化 |

## 常见问题

| 问题 | 解决 |
|---|---|
| 点 ▶ 没反应/一直转圈 | 等 Java 语言服务器启动；看底部「输出」→ Language Support for Java；不行就重启 VS Code |
| `javac` 不是内部或外部命令 | 重新打开终端/重启 VS Code（PATH 已加到用户环境）；或直接用 ▶ 运行 |
| 中文乱码 | VS Code 右下角编码选 UTF-8；命令行编译加 `-encoding UTF-8`，运行加 `-Dfile.encoding=UTF-8` |
| `class X is public, should be declared in a file named X.java` | 文件名必须和 public 类名一致（区分大小写） |
| 运行的是旧结果 | 先保存（Ctrl+S），再点 ▶；VS Code 已开启自动保存 |
| 提示选择 JDK | 选 `E:\Java\jdk-21`（通常会自动识别） |

## 学习路线

见同目录的 **`学习路线.md`**：从语法 → 面向对象 → 集合 → 异常/IO → 多线程 → JDBC → 项目，以及每个阶段该用哪些网站、怎么练。

## 推荐网站（桌面「学习工具」里已加好快捷方式）

- 菜鸟教程 Java（查语法示例）
- 廖雪峰 Java 教程（系统教程，适合入门）
- Java 官方教程 dev.java（官方，英文）
- JDK 21 API 文档（查类和方法）
- 力扣 LeetCode（刷题）
- 牛客网（Java 题库/面试题）
- JavaGuide（进阶/面试知识体系）
- B站、中国大学MOOC、PTA（已有）
