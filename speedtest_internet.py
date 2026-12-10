import speedtest

import plotly.graph_objects as go

sp=speedtest.Speedtest()
print("sp",sp)
speed=round(sp.download()/1e6,2)
fig=go.Figure(go.Indicator(
    mode="gauge+number",
    value=speed,
    title={"text":"||||download speed (Mbps)"},
    gauge={"axis":{"range":[0,100]}}

))
fig.show()
