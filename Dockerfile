FROM nginx:alpine

# تثبيت أداة curl لفحص صحة الخادم أوتوماتيكياً
RUN apk add --no-cache curl

# نسخ ملفات الموقع لـ المجلد الافتراضي لـ Nginx لداخل الحاوية
COPY src/ /usr/share/nginx/html/

# تحديد المنفذ الافتراضي لخادم الويب
EXPOSE 80

# تفعيل الـ Healthcheck للتأكد أن السيرفر شغال ومستقر ديماً
HEALTHCHECK --interval=10s --timeout=3s \
  CMD curl -f http://localhost/ || exit 1