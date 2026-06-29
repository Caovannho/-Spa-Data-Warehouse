# 🏪 SPA DATA WAREHOUSE

> Hệ thống kho dữ liệu và dashboard phân tích kinh doanh cho Spa

---

## 📌 GIỚI THIỆU

Dự án xây dựng hệ thống **Data Warehouse** và **Dashboard** phân tích kinh doanh cho Spa, bao gồm:

- 📊 Phân tích doanh thu, chi phí, lợi nhuận
- 👥 Quản lý khách hàng, nhân viên
- 📦 Quản lý tồn kho, sản phẩm
- 📈 Báo cáo trực quan hỗ trợ ra quyết định

---

## 🛠️ CÔNG NGHỆ SỬ DỤNG

| Công nghệ 			| Vai trò |
|-----------			|---------|
| **SQL Server 2022** 		| Data Warehouse |
| **SSIS** 			| ETL (Trích xuất - Chuyển đổi - Tải) |
| **SSAS** 			| Cube OLAP (Phân tích đa chiều) |
| **C# + ADOMD.NET** 		| Dashboard Windows Form |
| **Python + customtkinter**    | Dashboard phân tích trực quan |
| **MDX** 			| Truy vấn dữ liệu đa chiều |

---

## 📁 CẤU TRÚC DỰ ÁN
Spa-Data-Warehouse/
│
├── 📄 README.md
├── 📄 .gitignore
│
├── 📁 SQL_Spa_Kho/                         
│   ├── 📄 Tao_KhoDu_Lieu.sql                # Tạo database
│   ├── 📄 Dim_Date.sql                      # Dimension Date
│   ├── 📄 UpDate_FACT.sql                   # Cập nhật FACT
│   └── 📄 TruyVanMDX.mdx                    # Truy vấn MDX
│
├── 📁 SSIS_KhoDuLieu/                       # Project SSIS
│   ├── 📄 Integration Services.sln
│   ├── 📄 Integration Services.dtproj
│   ├── 📄 Package.dtsx
│   ├── 📄 Project.params
│   ├── 📄 Integration Services.database                           
│
├── 📁 SSAS/                                 #	Project Cube SSAS
│   └── 📁 MultidimensionalProject1/
│       ├── 📄 Spa_Cube.sln
│       ├── 📄 *.dwproj
│       ├── 📄 Data Source.ds
│       └── 📄 Spa Data Warehouse.cube
│
├── 📁 WindowsFormsApp_SpaAnalyzer/          #  Dashboard C#
│   ├── 📄 WindowsFormsApp_SpaAnalyzer.sln
│   ├── 📄 WindowsFormsApp_SpaAnalyzer.csproj
│   ├── 📄 Program.cs
│   ├── 📄 Form1.cs
│   ├── 📄 Form1.Designer.cs
│   ├── 📄 Form1.resx
│   ├── 📄 App.config
│   ├── 📄 packages.config                      
│
├── 📁 DashBoard_Spa_KDL/                    #  Dashboard Python
│   └── 📁 PyThon/
│       ├── 📄 Spa_DW_Dashboard.py           # Code chính
│       ├── 📄 Dashboard_PNG.png             # Ảnh demo
│       └── 📄 requirements.txt              
│
├── 📁 Nguồn/                                #  Dữ liệu nguồn
│   ├── 📁 EXECEL/
│   │   ├── 📄 File-Excel-cham-cong-nhan-vien-spa.xlsx
│   │   ├── 📄 File-Excel-quan-ly-khach-hang-Spa.xlsx
│   │   ├── 📄 File-Excel-quan-ly-kho-san-pham-spa.xlsx
│   │   ├── 📄 File-Excel-quan-ly-thu-chi-Spa.xlsx
│   │   └── 📄 File-Excel-Tinh-luong-nhan-vien-spa.xlsx
│   ├── 📁 SQL/
│   │   ├── 📄 Nguon_MySQL.sql               # MySQL dump chính
│   │   ├── 📄 Beauty db full.sql
│   │   ├── 📄 Beauty db procedures.sql
│   │   └── 📄 Beauty db triggers.sql
│   └── 📄 Link-Nguồn.docx
│
├── 📁 Sơ đồ dim_Fact/                     
│   └── 📄 dim_fact.png                      # Sơ đồ quan hệ DIM-FACT
