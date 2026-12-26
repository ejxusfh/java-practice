import java.util.Scanner;

// 第 2 课：输入 + 变量 + 运算
// Scanner 用来从键盘读入数据
public class InputSum {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("请输入第一个整数：");
        int a = sc.nextInt();
        System.out.print("请输入第二个整数：");
        int b = sc.nextInt();

        System.out.println(a + " + " + b + " = " + (a + b));
        System.out.println(a + " - " + b + " = " + (a - b));
        System.out.println(a + " * " + b + " = " + (a * b));

        if (b != 0) {
            System.out.println(a + " / " + b + " = " + ((double) a / b));
        } else {
            System.out.println("除数不能为 0");
        }

        sc.close();
    }
}
