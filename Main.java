package session18;

import java.util.Scanner;

public class Main {
    static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        ProductDAO dao = new ProductDAO();

        while (true) {
            System.out.println("**************** PRODUCT MANAGEMENT ****************");
            System.out.println("1. Danh sách sản phẩm");
            System.out.println("2. Thêm mới sản phẩm");
            System.out.println("3. Cập nhật sản phẩm");
            System.out.println("4. Xóa sản phẩm");
            System.out.println("5. Tìm kiếm theo tên");
            System.out.println("6. Sắp xếp theo giá tăng dần");
            System.out.println("7. Thống kê theo danh mục");
            System.out.println("8. Thoát");
            System.out.println("Mời bạn chọn: ");

            int choice = Integer.parseInt(sc.nextLine());

            switch (choice) {
                case 2:
                    break;
                case 8:
                    System.exit(0);
            }
        }
    }
}

