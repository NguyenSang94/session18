package session18;

import java.sql.Connection;
import java.sql.CallableStatement;

public class ProductDAO {

    public void addProduct(Product p) throws Exception {
        if (!ProductValidator.valid(p)) {
            System.err.println("Dữ liệu không hợp lệ");
            return;
        }

        Connection conn = ConnectionDB.getConnection();
        conn.setAutoCommit(false);

        CallableStatement cs =
                conn.prepareCall("{call sp_add_product(?,?,?,?,?)}");

        cs.setString(1, p.getName());
        cs.setFloat(2, p.getPrice());
        cs.setString(3, p.getTitle());
        cs.setDate(4, p.getCreated());
        cs.setString(5, p.getCatalog());

        cs.execute();
        conn.commit();

        conn.close();
        System.out.println("Thêm sản phẩm thành công");
    }
}

