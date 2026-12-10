import cv2
print(cv2.__version__)

import matplotlib.pyplot as plt

img = cv2.imread("image.jpg")
print("img=",img)
img_rgb = cv2.cvtColor(img, cv2.COLOR_BGR2RGB)

plt.imshow(img_rgb)
plt.axis("off")
plt.show()