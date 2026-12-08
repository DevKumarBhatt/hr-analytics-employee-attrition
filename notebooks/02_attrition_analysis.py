
from pathlib import Path
import pandas as pd

# Build the dataset path relative to this Python file
BASE_DIR = Path(__file__).resolve().parent.parent
DATA_PATH = BASE_DIR / "data" / "raw" / "WA_Fn-UseC_-HR-Employee-Attrition.csv"

df = pd.read_csv(DATA_PATH)

print("=" * 55)
print("HR ANALYTICS - BUSINESS ANALYSIS")
print("=" * 55)

# 1. Overall attrition rate
total_employees = len(df)
employees_left = (df["Attrition"] == "Yes").sum()

attrition_rate = (employees_left / total_employees) * 100

print("\n1. OVERALL ATTRITION RATE")
print(f"Total Employees: {total_employees}")
print(f"Employees Left: {employees_left}")
print(f"Attrition Rate: {attrition_rate:.2f}%")

# 2. Department-wise attrition
print("\n2. DEPARTMENT-WISE ATTRITION")

department_analysis = df.groupby("Department").agg(
    Total_Employees=("EmployeeNumber", "count"),
    Employees_Left=("Attrition", lambda x: (x == "Yes").sum())
)

department_analysis["Attrition_Rate"] = (
    department_analysis["Employees_Left"]
    / department_analysis["Total_Employees"] * 100
)

print(department_analysis.sort_values(
    by="Attrition_Rate", ascending=False
))

# 3. Job role-wise attrition
print("\n3. JOB ROLE-WISE ATTRITION")

job_analysis = df.groupby("JobRole").agg(
    Total_Employees=("EmployeeNumber", "count"),
    Employees_Left=("Attrition", lambda x: (x == "Yes").sum())
)

job_analysis["Attrition_Rate"] = (
    job_analysis["Employees_Left"]
    / job_analysis["Total_Employees"] * 100
)

print(job_analysis.sort_values(
    by="Attrition_Rate", ascending=False
))

# 4. Overtime analysis
print("\n4. OVERTIME AND ATTRITION")

overtime_analysis = df.groupby("OverTime").agg(
    Total_Employees=("EmployeeNumber", "count"),
    Employees_Left=("Attrition", lambda x: (x == "Yes").sum())
)

overtime_analysis["Attrition_Rate"] = (
    overtime_analysis["Employees_Left"]
    / overtime_analysis["Total_Employees"] * 100
)

print(overtime_analysis)

# 5. Age group analysis
print("\n5. AGE GROUP ANALYSIS")

df["AgeGroup"] = pd.cut(
    df["Age"],
    bins=[17, 25, 35, 45, 55, 65],
    labels=["18-25", "26-35", "36-45", "46-55", "56-65"]
)

age_analysis = df.groupby("AgeGroup", observed=False).agg(
    Total_Employees=("EmployeeNumber", "count"),
    Employees_Left=("Attrition", lambda x: (x == "Yes").sum())
)

age_analysis["Attrition_Rate"] = (
    age_analysis["Employees_Left"]
    / age_analysis["Total_Employees"] * 100
)

print(age_analysis)

print("\nBUSINESS ANALYSIS COMPLETED!")
