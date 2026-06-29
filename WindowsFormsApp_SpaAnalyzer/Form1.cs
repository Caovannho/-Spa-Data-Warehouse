using System;
using System.Data;
using System.Windows.Forms;
using Microsoft.AnalysisServices.AdomdClient;

namespace WindowsFormsApp_SpaAnalyzer
{
    public partial class Form1 : Form
    {
        private string connectionString = "Data Source=localhost\\MULTIDIM;Initial Catalog=MultidimensionalProject1";

        public Form1()
        {
            InitializeComponent();
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            cboLoaiBaoCao.Items.Add("📊 Tổng doanh thu");
            cboLoaiBaoCao.Items.Add("📉 Tổng chi phí");
            cboLoaiBaoCao.Items.Add("🏆 Tổng lương");
            cboLoaiBaoCao.Items.Add("📦 Tổng tồn kho");
            cboLoaiBaoCao.Items.Add("👥 Tổng số khách hàng");
            cboLoaiBaoCao.Items.Add("📅 Doanh thu theo năm");
            cboLoaiBaoCao.Items.Add("👥 Lương theo nhân viên");
            cboLoaiBaoCao.SelectedIndex = 0;
        }

        private void btnTaiDuLieu_Click(object sender, EventArgs e)
        {
            if (cboLoaiBaoCao.SelectedItem == null) return;

            string selected = cboLoaiBaoCao.SelectedItem.ToString();
            string mdx = GetMdxQuery(selected);
            DataTable dt = ExecuteMdx(mdx);

            dgvKetQua.DataSource = dt;
            lblTrangThai.Text = $"Đã tải {dt.Rows.Count} dòng - {DateTime.Now}";
        }

        private DataTable ExecuteMdx(string mdx)
        {
            DataTable dt = new DataTable();
            using (AdomdConnection conn = new AdomdConnection(connectionString))
            {
                conn.Open();
                using (AdomdCommand cmd = new AdomdCommand(mdx, conn))
                {
                    using (AdomdDataReader reader = cmd.ExecuteReader())
                    {
                        // Tạo cột
                        for (int i = 0; i < reader.FieldCount; i++)
                        {
                            dt.Columns.Add(reader.GetName(i), typeof(object));
                        }
                        // Đọc dữ liệu
                        while (reader.Read())
                        {
                            DataRow row = dt.NewRow();
                            for (int i = 0; i < reader.FieldCount; i++)
                            {
                                row[i] = reader[i];
                            }
                            dt.Rows.Add(row);
                        }
                    }
                }
            }
            return dt;
        }

        private string GetMdxQuery(string type)
        {
            switch (type)
            {
                case "📊 Tổng doanh thu":
                    return "SELECT [Measures].[Revenue - FACT Transaction] ON COLUMNS FROM [Spa Data Warehouse]";

                case "📉 Tổng chi phí":
                    return "SELECT [Measures].[Expense] ON COLUMNS FROM [Spa Data Warehouse]";

                case "🏆 Tổng lương":
                    return "SELECT [Measures].[Total Income] ON COLUMNS FROM [Spa Data Warehouse]";

                case "📦 Tổng tồn kho":
                    return "SELECT [Measures].[Stock Remaining] ON COLUMNS FROM [Spa Data Warehouse]";

                case "👥 Tổng số khách hàng":
                    return @"WITH MEMBER [Measures].[SoKhach] AS COUNT([DIM Customer].[Customer ID].Members)
                             SELECT [Measures].[SoKhach] ON COLUMNS FROM [Spa Data Warehouse]";

                case "📅 Doanh thu theo năm":
                    return @"SELECT [Measures].[Revenue - FACT Transaction] ON COLUMNS,
                                    [DIM Date].[Year].[Year].Members ON ROWS
                             FROM [Spa Data Warehouse]";

                case "👥 Lương theo nhân viên":
                    return @"SELECT [Measures].[Total Income] ON COLUMNS,
                                    [DIM Employee].[Fullname].Members ON ROWS
                             FROM [Spa Data Warehouse]";

                default:
                    return "SELECT [Measures].[Revenue - FACT Transaction] ON COLUMNS FROM [Spa Data Warehouse]";
            }
        }
    }
}