import numpy as np
import pandas as pd

# Read the CSV file into a DataFrame
# keep_default_na=False → prevents empty strings ("") from being automatically converted to NaN
df1 = pd.read_csv("marks.csv", keep_default_na=False)
df2 = pd.read_csv("student.csv", keep_default_na=False)
# Display first 5 rows to verify structure
print(df1.head())
print("------------------------------", sep="")  # prints a dashed line for readability
print(df2.head())
print("------------------------------", sep="")  # prints a dashed line for readability
# Check if *any* null (NaN) values exist anywhere in the dataset
# df1.isnull() → boolean DataFrame
# .any().any() → true if any cell in entire df1 is NaN
print(df1.isnull().any().any())
print("", sep="") # prints a blank line for readability
print(df2.isnull().any().any())
# Check if any cell contains an empty string ("")
# (df1 == "") → boolean DataFrame
# .any().any() → true if *any* empty string exists
print((df1 == "").any().any())
print("", sep="")  # prints a blank line for readability
print((df1 == "").any().any())
# More strict check: detects empty strings with spaces like "  "
# map → applies function to every element
# lambda checks: if value is a string AND stripping whitespace leads to an empty value
print(df1.map(lambda x: isinstance(x, str) and x.strip() == "").any().any())
print("", sep="")  # prints a blank line for readability
print(df2.map(lambda x: isinstance(x, str) and x.strip() == "").any().any())

