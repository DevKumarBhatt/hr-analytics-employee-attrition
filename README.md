# HR Analytics – Employee Attrition Analysis

## Project Overview
This project analyzes employee attrition using Python, SQL, and data visualization. The objective is to identify workforce patterns and understand factors associated with employees leaving an organization.

## Dataset
- Dataset: IBM HR Analytics Employee Attrition
- Total Records: 1,470
- Total Features: 35
- Attrition: Yes / No

## Technologies Used
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- MySQL
- SQL

## Project Structure
```text
hr-analytics-employee-attrition/
├── data/
│   ├── raw/
│   └── processed/
├── docs/
├── notebooks/
│   ├── 01_data_exploration.py
│   ├── 02_attrition_analysis.py
│   └── 03_attrition_visualization.py
├── reports/
│   ├── 01_attrition_distribution.png
│   ├── 02_department_attrition.png
│   ├── 03_jobrole_attrition.png
│   ├── 04_overtime_attrition.png
│   └── 05_age_distribution.png
├── sql/
│   └── 01_hr_analytics_complete_analysis.sql
└── requirements.txt
```

## Key Findings
- Total Employees: 1,470
- Employees Who Left: 237
- Active Employees: 1,233
- Overall Attrition Rate: 16.12%
- Average Employee Age: 36.92 years

## Visualizations

### 1. Employee Attrition Distribution
![Attrition Distribution](reports/01_attrition_distribution.png)

### 2. Department-wise Attrition
![Department Attrition](reports/02_department_attrition.png)

### 3. Job Role-wise Attrition
![Job Role Attrition](reports/03_jobrole_attrition.png)

### 4. Overtime and Attrition
![Overtime Attrition](reports/04_overtime_attrition.png)

### 5. Age Distribution
![Age Distribution](reports/05_age_distribution.png)

## How to Run the Project

1. Clone the repository.
2. Create and activate a Python virtual environment.
3. Install dependencies using:

```bash
pip install -r requirements.txt
```

4. Run the Python scripts from the notebooks folder.

## Author
Dev Kumar Bhatt