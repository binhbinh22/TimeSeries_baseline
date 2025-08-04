import numpy as np

# Đọc file .npy
file1 = np.load('/home/user11/binhnkt/Time-Series-Library/results/long_term_forecast_goog_60_60_TimeXer_custom_ftS_sp100_sl60_ll30_pl60_dm128_nh8_el2_dl1_df256_expand2_dc4_fc3_ebtimeF_dtTrue_Exp_2/pred.npy')
file2 = np.load('/home/user11/binhnkt/Time-Series-Library/results/long_term_forecast_goog_60_60_TimeXer_custom_ftS_sp100_sl60_ll30_pl60_dm128_nh8_el2_dl1_df256_expand2_dc4_fc3_ebtimeF_dtTrue_Exp_2/true.npy')

# In nội dung
print("Nội dung pred.npy:")
print(file1)

print("\nNội dung true.npy:")  # Thêm dòng trống để dễ đọc
print(file2)

file3= np.load('/home/user11/binhnkt/Time-Series-Library/results/long_term_forecast_goog_60_60_TimeXer_custom_ftS_sp100_sl60_ll30_pl60_dm128_nh8_el2_dl1_df256_expand2_dc4_fc3_ebtimeF_dtTrue_Exp_2/metrics.npy')
print("metric:")
print(file3)