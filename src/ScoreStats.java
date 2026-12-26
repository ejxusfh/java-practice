// 第 3 课：数组 + 循环 + 方法 + 字符串格式化
public class ScoreStats {
    public static void main(String[] args) {
        int[] scores = {88, 92, 76, 85, 90};

        int sum = 0;
        int max = scores[0];
        int min = scores[0];
        for (int s : scores) {
            sum += s;
            if (s > max) max = s;
            if (s < min) min = s;
        }
        double avg = (double) sum / scores.length;

        System.out.println("成绩：" + java.util.Arrays.toString(scores));
        System.out.println("总分：" + sum);
        System.out.println("平均分：" + String.format("%.2f", avg));
        System.out.println("最高分：" + max + "，最低分：" + min);
        System.out.println("等级：" + grade(avg));

        // 改一改：把上面的分数换成你自己的，再运行看看
    }

    static String grade(double avg) {
        if (avg >= 90) return "优秀";
        if (avg >= 80) return "良好";
        if (avg >= 60) return "及格";
        return "不及格";
    }
}
