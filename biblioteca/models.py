from django.db import models
from django.contrib.auth.models import User
from django.core.validators import MinValueValidator, MaxValueValidator
from django.utils import timezone


class PerfilLector(models.Model):
    usuario = models.OneToOneField(User, on_delete=models.CASCADE, related_name="perfil_biblioteca")
    nombres = models.CharField(max_length=80)
    apellidos = models.CharField(max_length=100)
    rut = models.CharField(max_length=12, unique=True)
    telefono = models.CharField(max_length=16)
    fecha_registro = models.DateTimeField(auto_now_add=True)
    def __str__(self):
        return f"{self.nombres} {self.apellidos} ({self.rut})"

class Libro(models.Model):
 isbn=models.CharField(max_length=20, unique=True)
 titulo=models.CharField(max_length=180, db_index=True)
 autor=models.CharField(max_length=140)
 categoria=models.CharField(max_length=80, blank=True)
 editorial=models.CharField(max_length=120, blank=True)
 año=models.PositiveSmallIntegerField(null=True, blank=True)
 descripcion=models.TextField(blank=True)
 activo=models.BooleanField(default=True)
 creado=models.DateTimeField(auto_now_add=True)
 precio = models.IntegerField(default=0)  # <-- Agrégalo si no está
 stock = models.IntegerField(default=0)
 imagen = models.CharField(max_length=255, blank=True, null=True, help_text="Ej: img/dune.jpg")
 class Meta: ordering=["titulo"]
 def __str__(self): return self.titulo
 @property
 def total_ejemplares(self): return self.ejemplares.count()
 @property
 def disponibles(self): return self.ejemplares.filter(estado="disponible").count()
 @property
 def promedio_resenas(self):
  r=list(self.resenas.values_list("puntuacion",flat=True))
  return round(sum(r)/len(r),1) if r else None
    
class Ejemplar(models.Model):
 ESTADOS=[("disponible","Disponible"),("prestado","Prestado"),("danado","Dañado"),("baja","Fuera de circulación")]
 libro=models.ForeignKey(Libro,on_delete=models.PROTECT,related_name="ejemplares")
 codigo=models.CharField(max_length=40,unique=True)
 estado=models.CharField(max_length=15,choices=ESTADOS,default="disponible")
 ubicacion=models.CharField(max_length=100,blank=True)
 observacion=models.CharField(max_length=250,blank=True)
 def __str__(self): return f"{self.codigo} · {self.libro.titulo}"

class Prestamo(models.Model):
 lector=models.ForeignKey(User,on_delete=models.PROTECT,related_name="prestamos_biblioteca")
 ejemplar=models.ForeignKey(Ejemplar,on_delete=models.PROTECT,related_name="prestamos")
 registrado_por=models.ForeignKey(User,on_delete=models.PROTECT,related_name="prestamos_registrados")
 inicio=models.DateTimeField(default=timezone.now)
 vencimiento=models.DateField()
 devolucion=models.DateTimeField(null=True,blank=True)
 estado=models.CharField(max_length=12,choices=[("activo","Activo"),("devuelto","Devuelto")],default="activo")
 renovaciones=models.PositiveSmallIntegerField(default=0)
 def __str__(self):
        return f"Prestamo de {self.ejemplar.libro.titulo} a {self.lector.username} (Vence: {self.vencimiento})"

class Reserva(models.Model):
 lector=models.ForeignKey(User,on_delete=models.CASCADE)
 libro=models.ForeignKey(Libro,on_delete=models.PROTECT,related_name="reservas")
 fecha=models.DateTimeField(auto_now_add=True)
 estado=models.CharField(max_length=15,choices=[("espera","En espera"),("disponible","Disponible para retiro"),("atendida","Atendida"),("cancelada","Cancelada")],default="espera")

class Resena(models.Model):
 libro=models.ForeignKey(Libro,on_delete=models.CASCADE,related_name="resenas")
 lector=models.ForeignKey(User,on_delete=models.CASCADE)
 puntuacion=models.PositiveSmallIntegerField(validators=[MinValueValidator(1),MaxValueValidator(5)])
 comentario=models.TextField(max_length=700)
 fecha=models.DateTimeField(auto_now_add=True)
 class Meta:
  ordering=["-fecha"]
  constraints=[models.UniqueConstraint(fields=["libro","lector"],name="una_resena_por_lector_libro")]

class Multa(models.Model):
 lector=models.ForeignKey(User,on_delete=models.PROTECT,related_name="multas_biblioteca")
 prestamo=models.ForeignKey(Prestamo,on_delete=models.PROTECT,null=True,blank=True)
 motivo=models.CharField(max_length=220)
 monto = models.IntegerField(default=5000)
 fecha=models.DateTimeField(auto_now_add=True)
 pagada=models.BooleanField(default=False)

class Auditoria(models.Model):
 actor=models.ForeignKey(User,on_delete=models.SET_NULL,null=True)
 accion=models.CharField(max_length=100)
 detalle=models.TextField(blank=True)
 ip=models.GenericIPAddressField(null=True,blank=True)
 fecha=models.DateTimeField(auto_now_add=True)
