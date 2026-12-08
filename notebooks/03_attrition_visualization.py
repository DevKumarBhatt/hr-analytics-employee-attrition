
from pathlib import Path

import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Project paths
BASE_DIR = Path(__file__).resolve().parent.parent
DATA_PATH = BASE_DIR / "data" / "raw" / "WA_Fn-UseC_-HR-Employee-Attrition.csv"
REPORT_DIR = BASE_DIR / "reports"

# Create reports folder
REPORT_DIR.mkdir(parents=True, exist_ok=True)

# Load dataset
df = pd.read_csv(DATA_PATH)

# Set chart style
sns.set_theme(style="whitegrid", palette="Set2")

# 1. Overall Attrition
plt.figure(figsize=(7, 5))
sns.countplot(data=df, x="Attrition")
plt.title("Employee Attrition Distribution")
plt.xlabel("Attrition")
plt.ylabel("Number of Employees")
plt.tight_layout()
plt.savefig(REPORT_DIR / "01_attrition_distribution.png", dpi=300)
plt.show()
plt.close()

# 2. Department-wise Attrition
plt.figure(figsize=(9, 5))
sns.countplot(data=df, x="Department", hue="Attrition")
plt.title("Employee Attrition by Department")
plt.xlabel("Department")
plt.ylabel("Number of Employees")
plt.tight_layout()
plt.savefig(REPORT_DIR / "02_department_attrition.png", dpi=300)
plt.show()
plt.close()

# 3. Job Role-wise Attrition
plt.figure(figsize=(12, 6))
sns.countplot(
    data=df,
    y="JobRole",
    hue="Attrition",
    order=df["JobRole"].value_counts().index
)
plt.title("Employee Attrition by Job Role")
plt.xlabel("Number of Employees")
plt.ylabel("Job Role")
plt.tight_layout()
plt.savefig(REPORT_DIR / "03_jobrole_attrition.png", dpi=300)
plt.show()
plt.close()

# 4. Overtime and Attrition
plt.figure(figsize=(7, 5))
sns.countplot(data=df, x="OverTime", hue="Attrition")
plt.title("Overtime vs Employee Attrition")
plt.xlabel("Overtime")
plt.ylabel("Number of Employees")
plt.tight_layout()
plt.savefig(REPORT_DIR / "04_overtime_attrition.png", dpi=300)
plt.show()
plt.close()

# 5. Age Distribution by Attrition
plt.figure(figsize=(9, 5))
sns.histplot(
    data=df,
    x="Age",
    hue="Attrition",
    bins=20,
    kde=True,
    multiple="stack"
)
plt.title("Age Distribution by Attrition")
plt.xlabel("Age")
plt.ylabel("Number of Employees")
plt.tight_layout()
plt.savefig(REPORT_DIR / "05_age_distribution.png", dpi=300)
plt.show()
plt.close()

print("\nAll visualizations created successfully!")
print(f"Charts saved in: {REPORT_DIR}")
