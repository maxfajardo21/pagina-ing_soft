from django.contrib import admin
from django.urls import path, include
from biblioteca import views
urlpatterns = [
 path("administracion-django/", admin.site.urls),
 path("", views.inicio, name="inicio"),
 path("cuenta/ingresar/", views.ingresar, name="ingresar"),
 path("cuenta/crear/", views.registrar, name="registrar"),
 path("cuenta/salir/", views.salir, name="salir"),
 path("catalogo/", views.catalogo, name="catalogo"),
 path("libro/<int:pk>/", views.detalle_libro, name="detalle_libro"),
 path("libro/<int:pk>/reservar/", views.reservar, name="reservar"),
 path("libro/<int:pk>/resena/", views.crear_resena, name="crear_resena"),
 path("mi-cuenta/", views.mi_cuenta, name="mi_cuenta"),
 path("administracion/", views.panel_admin, name="panel_admin"),
 path("administracion/libro/nuevo/", views.crear_libro, name="crear_libro"),
 path("administracion/ejemplar/nuevo/", views.crear_ejemplar, name="crear_ejemplar"),
 path("administracion/ejemplar/<int:pk>/editar/", views.editar_ejemplar, name="editar_ejemplar"),
 path("administracion/multa/nueva/", views.crear_multa, name="crear_multa"),
 path("administracion/prestamo/<int:pk>/devolver/", views.devolver, name="devolver"),
 path("administracion/reserva/<int:pk>/aceptar/", views.aceptar_reserva, name="aceptar_reserva"),
 path('admin-panel/libro/<int:pk>/editar/', views.editar_libro, name='editar_libro'),
 path('administracion/inventario/', views.inventario_view, name='inventario'),
]
