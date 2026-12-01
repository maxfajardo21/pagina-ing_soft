from django.contrib import admin
from .models import Libro, Ejemplar, Prestamo, Reserva, Resena, Multa, Auditoria
admin.site.register([Libro,Ejemplar,Prestamo,Reserva,Resena,Multa,Auditoria])
