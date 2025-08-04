import pandas as pd

df = pd.read_csv('AMZN.csv')

extracted_df = df[['Date', 'Close']]

extracted_df.to_csv('AMZN.csv', index=False)

# Kiểm tra kết quả
print("Đã tạo file a.csv thành công!")

