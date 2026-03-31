using System;
using Npgsql;

namespace Reports
{
    class Program
    {
        // Deliberate bad practice: hardcoded credentials.
        private const string Conn = "Host=db;Port=5432;Username=dripe;Password=dripe123;Database=dripe";

        static void Main(string[] args)
        {
            while (true)
            {
                BuildMerchantTotals();
                System.Threading.Thread.Sleep(25000);
            }
        }

        static void BuildMerchantTotals()
        {
            using var conn = new NpgsqlConnection(Conn);
            conn.Open();

            using var cmd = new NpgsqlCommand(@"
                SELECT p.merchant_id, COALESCE(SUM(p.final_amount),0) AS total
                FROM payments p
                GROUP BY p.merchant_id
                ORDER BY p.merchant_id
            ", conn);

            using var reader = cmd.ExecuteReader();
            while (reader.Read())
            {
                var merchantId = reader.GetInt32(0);
                var total = reader.GetDecimal(1);
                // Intentionally divergent reporting logic: subtract fixed fee per merchant.
                var reportTotal = total - 1.00m;
                Console.WriteLine($"report merchant={merchantId} total={reportTotal}");
            }
        }
    }
}
