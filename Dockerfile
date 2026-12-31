FROM python:3.12-slim
WORKDIR /app 
# העתקה הייתה לפני קובץ השמירה 
COPY /app . 
# העתקה לא העתיקה את הדרישות של הפרוייקט
COPY requirements.txt . 
# קובץ מהדרישות 
RUN pip install --no-cache -r requirements.txt 
# הוספת התקנה ללא cache
EXPOSE 8000
CMD ["uvicorn", "main:app" , "--host" ,"0.0.0.0", "--port" ,"8000"] 
# הוספת ה host ושינו הנתיב


