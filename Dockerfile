# استفاده از ایمیج رسمی Node.js به عنوان بیس
FROM node:lts-slim

# تنظیم دایرکتوری کاری
WORKDIR /usr/src/app

# کپی کردن package.json و نصب وابستگی‌ها
COPY package*.json ./
RUN npm install --omit=dev

# کپی کردن سایر فایل‌های پروژه (اختیاری، اگر فایل پیکربندی دارید)
# COPY . .

# پورت پیش‌فرض n8n
EXPOSE 5678

# اجرای دستور شروع n8n
# متغیرهای محیطی N8N_HOST و WEBHOOK_URL در زمان اجرا توسط Render تزریق خواهند شد.
CMD ["npm", "start"]