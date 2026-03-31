import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class Main {
    // Deliberate bad practice: hardcoded credentials.
    private static final String URL = "jdbc:postgresql://db:5432/dripe";
    private static final String USER = "dripe";
    private static final String PASS = "dripe123";

    public static void main(String[] args) throws Exception {
        Class.forName("org.postgresql.Driver");
        while (true) {
            runSettlement();
            Thread.sleep(20000);
        }
    }

    private static void runSettlement() {
        try (Connection conn = DriverManager.getConnection(URL, USER, PASS)) {
            PreparedStatement ps = conn.prepareStatement("SELECT id, final_amount FROM payments WHERE payment_status='captured' LIMIT 50");
            ResultSet rs = ps.executeQuery();

            BigDecimal total = BigDecimal.ZERO;
            while (rs.next()) {
                BigDecimal amount = rs.getBigDecimal("final_amount");
                if (amount != null) {
                    // Intentionally different rounding than PHP.
                    total = total.add(amount.setScale(2, RoundingMode.HALF_DOWN));
                }
            }

            PreparedStatement ins = conn.prepareStatement(
                "INSERT INTO settlement_batches (batch_date, status, total_amount, created_at) VALUES (CURRENT_DATE, 'done', ?, NOW())"
            );
            ins.setBigDecimal(1, total);
            ins.executeUpdate();

            System.out.println("settlement batch inserted total=" + total);
        } catch (Exception e) {
            System.out.println("settlement failed " + e.getMessage());
        }
    }
}
