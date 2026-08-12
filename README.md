# 🚗 Vehicle Maintenance Dashboard

## 📖 Summary
This project is a **Vehicle Maintenance Dashboard** built using **SQL + Power BI (DAX)**.  
It helps analyze and monitor fleet health by combining raw vehicle data with calculated KPIs.

- 🛠 **SQL** → Database schema + 20 queries for vehicle service, repair costs, battery, brake pads, fuel efficiency, etc.  
- 📊 **Power BI (DAX)** → Measures and calculated columns for KPIs like AvgFuelGap, OverdueVehicles, AvgRepairCost, WeakBatteries, CriticalBrakePads.  
- 📈 **Dashboard Visuals** → KPI Cards, Bar Charts, Pie Charts, Gauge Charts, and Tables for detailed insights.  
- 🎯 **Goal** → Provide a clear, interactive view of vehicle performance, overdue services, and critical issues for better decision‑making.

---

## 📂 Project Structure
VehicleMaintenanceDashboard/
│
├── vehicle_service_repair_dataset.xlsx   # Raw dataset
├── VehicleMaintenanceDB.sql              # SQL schema + queries
├── vehicledata.pbix                      # Power BI dashboard file
└── README.md                             # Documentation

---

## 🛠 Setup Instructions

### 1. Database Setup
1. Run `VehicleMaintenanceDB.sql` in SQL Server (or your preferred RDBMS).
2. This will create the `VehicleData` table and insert sample records.

### 2. Power BI Setup
1. Open `vehicledata.pbix` in Power BI Desktop.
2. Connect to your SQL database.
3. Refresh the data connection.

---

## 📊 Dashboard Features

### 🔝 KPI Cards
- OverdueVehicles → Count of overdue vehicles  
- PercentOverdue → Percentage overdue  
- AvgRepairCost → Average repair cost  
- AvgFuelGap → Average fuel efficiency gap  
- AvgVehicleAge → Average vehicle age  

### 📈 Charts
- Bar Chart → Top 5 vehicles by repair cost  
- Pie Chart → Warning lights active vs inactive  
- Gauge Chart → Fuel efficiency gap  
- Line Chart → Overdue vehicles trend over time  

### 📋 Tables
- Weak Batteries (Voltage < 12V or Age > 36 months)  
- Critical Brake Pads (Thickness < 3mm)  
- Urgent Repairs list  
- Noise/Vibration issues  

---

## 🚀 Usage
1. Clone the repository:
   ```bash
   git clone https://github.com/ankit-kumar/VehicleMaintenanceDashboard.git
📌 Author
👤 Ankit Kumar  
🎓 Aspiring Data Analyst | SQL • Power BI • Python • Tableau
📍 India
