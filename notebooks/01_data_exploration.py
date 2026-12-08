import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

print("=" * 55)
print("HR ANALYTICS - EMPLOYEE ATTRITIONN ANALYSIS")
print("=" * 55)

file_path = "data/raw/WA_Fn-UseC_-HR-Employee-Attrition.csv"

df = pd.read_csv(file_path)

print("\n1. FIRST  5 EMPLOYEES RECORDS")
print(df.head())

print("\n2. DATASET SHAPE")
print("Rows:", df.shape[0])
print("Columns:", df.shape[1])

print("\n3. DATASET INFORMATION")
df.info()

print("\n4. STATISTICAL SUMMARY")
print(df.describe())


print("\n5. MISSING VALUES")
print(df.isnull().sum())


print("\n6. DUPLICATE RECORDS")
print("Duplicates:", df.duplicated().sum())

print("\n7. EMPLOYEE ATTRITION")
print(df["Attrition"].value_counts())

print("\nDATA EXPLORATION COMPLETED!")

