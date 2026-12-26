// 第 1 个 Java 程序
// 运行：VS Code 里点右上角 ▶（Run Java），或双击 运行Hello.bat
public class Hello {
    public static void main(String[] args) {
        System.out.println("你好，Java！");
        int age = 19;
        System.out.println("我今年 " + age + " 岁，明年 " + (age + 1) + " 岁");
        System.out.println("Java 版本：" + System.getProperty("java.version"));
    }
}
