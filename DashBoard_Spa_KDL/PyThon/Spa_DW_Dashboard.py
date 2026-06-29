import customtkinter as ctk
import pyodbc
import pandas as pd
import matplotlib.pyplot as plt
from matplotlib.backends.backend_tkagg import FigureCanvasTkAgg
from datetime import datetime
import warnings
from tkinter import messagebox

warnings.filterwarnings('ignore')

# Font
plt.rcParams['font.family'] = 'Segoe UI'
plt.rcParams['axes.unicode_minus'] = False

# Giao diện
ctk.set_appearance_mode("light")
ctk.set_default_color_theme("blue")

# ========== KẾT NỐI SQL ==========
SERVER_NAME = "LAPTOP-QAF1MG9L"  # 
DATABASE_NAME = "Spa_DataWarehouse"

conn_str = (
    f"Driver={{ODBC Driver 17 for SQL Server}};"
    f"Server={SERVER_NAME};"
    f"Database={DATABASE_NAME};"
    f"Trusted_Connection=yes;"
)

class DashboardCompact:
    def __init__(self):
        self.root = ctk.CTk()
        self.root.title("🏪 Dashboard Spa - Phân Tích Kinh Doanh")
        self.root.geometry("1350x750")
        self.root.resizable(False, False)
        
        self.colors = {
            'primary': '#1E88E5', 'success': '#2E7D32', 'warning': '#F57C00',
            'danger': '#D32F2F', 'purple': '#6A1B9A', 'teal': '#00796B',
            'bg': '#F0F2F5', 'orange': '#FF6D00', 'pink': '#C2185B'
        }
        
        self.load_data()
        self.create_dashboard()
    
    def load_data(self):
        try:
            conn = pyodbc.connect(conn_str, timeout=30)
            
            self.df_customer = pd.read_sql("SELECT * FROM DIM_Customer", conn)
            self.df_employee = pd.read_sql("SELECT * FROM DIM_Employee", conn)
            self.df_product = pd.read_sql("SELECT * FROM DIM_Product", conn)
            self.df_appointment = pd.read_sql("SELECT * FROM FACT_Appointment", conn)
            self.df_purchase = pd.read_sql("SELECT * FROM FACT_Purchase", conn)
            self.df_salary = pd.read_sql("SELECT * FROM FACT_Salary", conn)
            self.df_inventory = pd.read_sql("SELECT * FROM FACT_Inventory", conn)
            self.df_transaction = pd.read_sql("SELECT * FROM FACT_Transaction", conn)
            
            conn.close()
            
            # Tính toán
            self.tong_thu = self.df_transaction[self.df_transaction['revenue'] > 0]['revenue'].sum() if not self.df_transaction.empty else 0
            self.tong_chi = self.df_transaction[self.df_transaction['expense'] > 0]['expense'].sum() if not self.df_transaction.empty else 0
            self.tong_khach = len(self.df_customer)
            self.tong_nv = len(self.df_employee)
            self.tong_lich = len(self.df_appointment)
            self.tong_ban = len(self.df_purchase)
            self.tong_luong = self.df_salary['totalIncome'].sum() if not self.df_salary.empty else 0
            self.tong_ton = self.df_inventory['stockRemaining'].sum() if not self.df_inventory.empty else 0
            self.gia_tri_ton = self.df_inventory['totalCost'].sum() if not self.df_inventory.empty else 0
            
            # Giới tính
            if not self.df_customer.empty:
                self.gioi_tinh = self.df_customer['gender'].dropna().value_counts()
            else:
                self.gioi_tinh = pd.Series()
            
            # Nguồn khách
            if not self.df_customer.empty:
                self.nguon_khach = self.df_customer['sourceName'].dropna().value_counts().head(4)
            else:
                self.nguon_khach = pd.Series()
            
            # Top sản phẩm
            if not self.df_purchase.empty and not self.df_product.empty:
                df_pp = self.df_purchase.merge(self.df_product, on='productID')
                self.top_sp = df_pp.groupby('productname')['revenue'].sum().sort_values(ascending=False).head(4)
            else:
                self.top_sp = pd.Series()
                
        except Exception as e:
            messagebox.showerror("Lỗi", f"Không kết nối được!\n{str(e)}")
            self.root.destroy()
    
    def create_dashboard(self):
        # Frame chính
        main = ctk.CTkFrame(self.root, fg_color=self.colors['bg'], corner_radius=0)
        main.pack(fill="both", expand=True, padx=10, pady=10)
        
        # Header
        header = ctk.CTkFrame(main, fg_color="white", corner_radius=10, height=60)
        header.pack(fill="x", pady=(0, 10))
        header.pack_propagate(False)
        ctk.CTkLabel(header, text="🏪 SPA DATA WAREHOUSE DASHBOARD", 
                     font=ctk.CTkFont(size=22, weight="bold"), text_color=self.colors['primary']).pack(expand=True)
        
        # === HÀNG 1: KPI (4 cột) ===
        row1 = ctk.CTkFrame(main, fg_color="transparent")
        row1.pack(fill="x", pady=5)
        
        kpi_data = [
            ("💰 Doanh thu", f"{self.tong_thu/1_000_000:.1f}tr", self.colors['success']),
            ("💸 Chi phí", f"{self.tong_chi/1_000_000:.1f}tr", self.colors['danger']),
            ("📈 Lợi nhuận", f"{(self.tong_thu - self.tong_chi)/1_000_000:.1f}tr", self.colors['primary']),
            ("👥 Khách hàng", f"{self.tong_khach}", self.colors['purple'])
        ]
        
        for i, (title, value, color) in enumerate(kpi_data):
            card = ctk.CTkFrame(row1, fg_color="white", corner_radius=10)
            card.grid(row=0, column=i, padx=5, pady=5, sticky="nsew")
            row1.grid_columnconfigure(i, weight=1)
            ctk.CTkLabel(card, text=title, font=ctk.CTkFont(size=12), text_color="#666").pack(pady=(10,0))
            ctk.CTkLabel(card, text=value, font=ctk.CTkFont(size=24, weight="bold"), text_color=color).pack(pady=(0,10))
        
        # === HÀNG 2: KPI (4 cột) ===
        row2 = ctk.CTkFrame(main, fg_color="transparent")
        row2.pack(fill="x", pady=5)
        
        kpi_data2 = [
            ("👨‍💼 Nhân viên", f"{self.tong_nv}", self.colors['teal']),
            ("📅 Lịch hẹn", f"{self.tong_lich}", self.colors['warning']),
            ("🛒 Giao dịch", f"{self.tong_ban}", self.colors['orange']),
            ("💰 Lương", f"{self.tong_luong/1_000_000:.1f}tr", self.colors['pink'])
        ]
        
        for i, (title, value, color) in enumerate(kpi_data2):
            card = ctk.CTkFrame(row2, fg_color="white", corner_radius=10)
            card.grid(row=0, column=i, padx=5, pady=5, sticky="nsew")
            row2.grid_columnconfigure(i, weight=1)
            ctk.CTkLabel(card, text=title, font=ctk.CTkFont(size=12), text_color="#666").pack(pady=(10,0))
            ctk.CTkLabel(card, text=value, font=ctk.CTkFont(size=24, weight="bold"), text_color=color).pack(pady=(0,10))
        
        # === HÀNG 3: 2 BIỂU ĐỒ NHỎ ===
        row3 = ctk.CTkFrame(main, fg_color="transparent")
        row3.pack(fill="x", pady=5)
        
        # Biểu đồ giới tính
        frame_gender = ctk.CTkFrame(row3, fg_color="white", corner_radius=10)
        frame_gender.grid(row=0, column=0, padx=5, pady=5, sticky="nsew")
        row3.grid_columnconfigure(0, weight=1)
        row3.grid_columnconfigure(1, weight=1)
        
        ctk.CTkLabel(frame_gender, text="👥 Giới tính khách hàng", font=ctk.CTkFont(size=13, weight="bold")).pack(pady=(10,0))
        if len(self.gioi_tinh) > 0:
            fig1, ax1 = plt.subplots(figsize=(3, 2.5))
            ax1.pie(self.gioi_tinh.values, labels=self.gioi_tinh.index, autopct='%1.0f%%', 
                    colors=[self.colors['primary'], self.colors['pink']])
            canvas1 = FigureCanvasTkAgg(fig1, frame_gender)
            canvas1.draw()
            canvas1.get_tk_widget().pack(pady=5)
        else:
            ctk.CTkLabel(frame_gender, text="Chưa có dữ liệu", text_color="red").pack(pady=20)
        
        # Biểu đồ nguồn khách
        frame_source = ctk.CTkFrame(row3, fg_color="white", corner_radius=10)
        frame_source.grid(row=0, column=1, padx=5, pady=5, sticky="nsew")
        ctk.CTkLabel(frame_source, text="📢 Nguồn khách hàng", font=ctk.CTkFont(size=13, weight="bold")).pack(pady=(10,0))
        if len(self.nguon_khach) > 0:
            fig2, ax2 = plt.subplots(figsize=(3.5, 2.5))
            ax2.barh(self.nguon_khach.index, self.nguon_khach.values, color=self.colors['orange'])
            ax2.set_xlabel('Số lượng')
            plt.tight_layout()
            canvas2 = FigureCanvasTkAgg(fig2, frame_source)
            canvas2.draw()
            canvas2.get_tk_widget().pack(pady=5)
        else:
            ctk.CTkLabel(frame_source, text="Chưa có dữ liệu", text_color="red").pack(pady=20)
        
        # === HÀNG 4: 2 BIỂU ĐỒ ===
        row4 = ctk.CTkFrame(main, fg_color="transparent")
        row4.pack(fill="x", pady=5)
        
        # Top sản phẩm
        frame_product = ctk.CTkFrame(row4, fg_color="white", corner_radius=10)
        frame_product.grid(row=0, column=0, padx=5, pady=5, sticky="nsew")
        row4.grid_columnconfigure(0, weight=1)
        row4.grid_columnconfigure(1, weight=1)
        
        ctk.CTkLabel(frame_product, text="🏆 Top sản phẩm bán chạy", font=ctk.CTkFont(size=13, weight="bold")).pack(pady=(10,0))
        if len(self.top_sp) > 0:
            fig3, ax3 = plt.subplots(figsize=(3.5, 2.5))
            ax3.barh(self.top_sp.index, self.top_sp.values/1_000_000, color=self.colors['teal'])
            ax3.set_xlabel('Doanh thu (Triệu VND)')
            plt.tight_layout()
            canvas3 = FigureCanvasTkAgg(fig3, frame_product)
            canvas3.draw()
            canvas3.get_tk_widget().pack(pady=5)
        else:
            ctk.CTkLabel(frame_product, text="Chưa có dữ liệu", text_color="red").pack(pady=20)
        
        # Kho hàng
        frame_stock = ctk.CTkFrame(row4, fg_color="white", corner_radius=10)
        frame_stock.grid(row=0, column=1, padx=5, pady=5, sticky="nsew")
        ctk.CTkLabel(frame_stock, text="📦 Tình trạng kho", font=ctk.CTkFont(size=13, weight="bold")).pack(pady=(10,0))
        
        stock_frame = ctk.CTkFrame(frame_stock, fg_color="transparent")
        stock_frame.pack(expand=True, fill="both", pady=10)
        
        ctk.CTkLabel(stock_frame, text=f"Tổng tồn kho", font=ctk.CTkFont(size=12)).pack()
        ctk.CTkLabel(stock_frame, text=f"{self.tong_ton:,} sản phẩm", font=ctk.CTkFont(size=18, weight="bold"), text_color=self.colors['warning']).pack()
        
        ctk.CTkLabel(stock_frame, text=f"Giá trị tồn kho", font=ctk.CTkFont(size=12)).pack(pady=(10,0))
        ctk.CTkLabel(stock_frame, text=f"{self.gia_tri_ton/1_000_000:.1f} Triệu VND", font=ctk.CTkFont(size=16, weight="bold"), text_color=self.colors['danger']).pack()
        
        # === HÀNG 5: Thu chi theo tháng ===
        row5 = ctk.CTkFrame(main, fg_color="white", corner_radius=10)
        row5.pack(fill="x", pady=5)
        ctk.CTkLabel(row5, text="💰 Thu - Chi theo thời gian", font=ctk.CTkFont(size=13, weight="bold")).pack(pady=(10,0))
        
        # Lấy dữ liệu thu chi theo tháng
        if not self.df_transaction.empty:
            self.df_transaction['date'] = pd.to_datetime(self.df_transaction['dateKey'].astype(str), format='%Y%m%d', errors='coerce')
            df_tc = self.df_transaction.dropna(subset=['date'])
            df_tc['thang'] = df_tc['date'].dt.strftime('%Y-%m')
            thu_thang = df_tc[df_tc['revenue'] > 0].groupby('thang')['revenue'].sum()
            chi_thang = df_tc[df_tc['expense'] > 0].groupby('thang')['expense'].sum()
            
            if len(thu_thang) > 0 or len(chi_thang) > 0:
                fig4, ax4 = plt.subplots(figsize=(8, 3))
                all_months = sorted(set(thu_thang.index) | set(chi_thang.index))
                thu_vals = [thu_thang.get(m, 0)/1_000_000 for m in all_months]
                chi_vals = [chi_thang.get(m, 0)/1_000_000 for m in all_months]
                
                x = range(len(all_months))
                width = 0.35
                ax4.bar([i - width/2 for i in x], thu_vals, width, label='Thu', color=self.colors['success'])
                ax4.bar([i + width/2 for i in x], chi_vals, width, label='Chi', color=self.colors['danger'])
                ax4.set_xticks(x)
                ax4.set_xticklabels(all_months, rotation=45, ha='right')
                ax4.set_ylabel('Triệu VND')
                ax4.legend()
                ax4.set_title('Thu - Chi theo tháng (Triệu VND)')
                plt.tight_layout()
                canvas4 = FigureCanvasTkAgg(fig4, row5)
                canvas4.draw()
                canvas4.get_tk_widget().pack(pady=10, padx=10, fill="both", expand=True)
            else:
                ctk.CTkLabel(row5, text="Chưa có dữ liệu thu chi theo tháng", text_color="red").pack(pady=20)
        else:
            ctk.CTkLabel(row5, text="Chưa có dữ liệu thu chi", text_color="red").pack(pady=20)
        
        # Footer
        footer = ctk.CTkFrame(main, fg_color="transparent", height=30)
        footer.pack(fill="x", pady=(10,0))
        ctk.CTkLabel(footer, text=f"Cập nhật: {datetime.now().strftime('%d/%m/%Y %H:%M:%S')}", 
                     font=ctk.CTkFont(size=10), text_color="#888").pack()
        
        # Khởi chạy
        self.root.mainloop()

if __name__ == "__main__":
    app = DashboardCompact()