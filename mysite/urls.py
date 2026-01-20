from django.contrib import admin
from django.urls import path
from django.http import HttpResponse

# Ini fungsi tampilan (View) sederhana
def home(request):
    return HttpResponse("""
        <div style='text-align: center; margin-top: 50px; font-family: sans-serif;'>
            <h1 style='color: #2c3e50;'>🚀 MISSION ACCOMPLISHED! 🚀</h1>
            <p>Halo, saya <b>Arif Hidayatulloh</b> (CTO Neo One Global).</p>
            <p>Server ini berhasil saya deploy sendiri menggunakan Docker.</p>
        </div>
    """)

urlpatterns = [
    path('admin/', admin.site.urls),
    path('', home), # Arahkan halaman depan ('') ke fungsi home di atas
]