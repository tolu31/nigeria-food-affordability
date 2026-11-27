import pandas as pd
p = r'data\raw\wafct\WAFCT_2019.xlsx'
x = pd.read_excel(p, sheet_name='03 NV_sum_39 (per 100g EP)', header=None)
print('shape', x.shape)
for i in range(x.shape[1]):
    print(i, '|', str(x.iloc[2, i]).strip(), '|', str(x.iloc[0, i]).replace('\n', ' ')[:45])
names = x.iloc[4:, 1].astype(str).str.lower()
for k in ['rice','gari','garri','cassava','yam','maize','bean','groundnut','peanut','fish','beef','onion','egg']:
    print(k, int(names.str.contains(k).sum()))
