# # 1. Gunakan Python versi ringan (slim) sebagai dasar
# FROM python:3.10-slim

# # 2. Atur agar log Python langsung muncul (berguna buat debugging)
# ENV PYTHONUNBUFFERED=1

# # 3. Buat folder kerja di dalam container
# WORKDIR /app

# # 4. Copy daftar belanjaan & install library-nya
# COPY requirements.txt /app/
# RUN pip install --no-cache-dir -r requirements.txt

# # 5. Copy seluruh kode proyek ke dalam container
# COPY . /app/

# # 6. Perintah untuk menjalankan aplikasi saat container dinyalakan
# # Gunicorn akan melayani di port 8000
# CMD ["gunicorn", "--bind", "0.0.0.0:8000", "mysite.wsgi:application"]

FROM python:3.10-slim

ENV PYTHONUNBUFFERED=1
WORKDIR /app

# --- BAGIAN BARU: Install driver database sistem ---
RUN apt-get update && apt-get install -y \
    pkg-config \
    default-libmysqlclient-dev \
    build-essential \
    && rm -rf /var/lib/apt/lists/*
# ---------------------------------------------------

COPY requirements.txt /app/
RUN pip install --no-cache-dir -r requirements.txt

COPY . /app/

CMD ["gunicorn", "--bind", "0.0.0.0:8000", "mysite.wsgi:application"]