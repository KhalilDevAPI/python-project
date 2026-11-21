import qrcode

cart_bank = "5022291332056793"

admin_bank="\nبانک پاسارگاد*******خلیل اشرفی"




input_phonenumber=int(input("please enter mobile==\t"))

input_socialmedia=input("enter account instagram==\t")


print("\n input mobile",input_phonenumber)
print("instagram",input_socialmedia)



# ایجاد شئ QRCode
qr = qrcode.QRCode(
    version=1,  # نسخه اندازه QR Code
    error_correction=qrcode.constants.ERROR_CORRECT_L,  # سطح اصلاح خطا
    box_size=10,  # اندازه هر جعبه در QR Code
    border=4,  # تعداد جعبه‌ها برای مرز
)
# افزودن داده به کد QR

qr.add_data(cart_bank)
qr.add_data("\n")
qr.add_data(admin_bank)
qr.add_data("\n")
qr.add_data("واتس اپ-روبیکا-ایتا")
qr.add_data("\n")
qr.add_data(input_phonenumber)
qr.add_data("\ninstagram****::::")
qr.add_data(input_socialmedia)
qr.make(fit=True)
# ایجاد تصویر از کد QR
img = qr.make_image(fill='black', back_color='blue')
# ذخیره تصویر
img.save("qrcode.png")