from django.core.management.base import BaseCommand
from django.contrib.auth.models import User,Group
from biblioteca.models import Libro,Ejemplar,Resena
class Command(BaseCommand):
 help="Crea ejemplos de libros y usuarios para probar el prototipo."
 def handle(self,*args,**kwargs):
  admin_group,_=Group.objects.get_or_create(name="Administrador")
  lector_group,_=Group.objects.get_or_create(name="Lector")
  admin,_=User.objects.get_or_create(username="admin_biblioteca",defaults={"email":"admin@biblioteca.local","is_staff":True})
  admin.set_password("AdminDemo123!");admin.is_staff=True;admin.save();admin.groups.add(admin_group)
  lector,_=User.objects.get_or_create(username="lector_demo",defaults={"email":"lector@biblioteca.local"})
  lector.set_password("LectorDemo123!");lector.save();lector.groups.add(lector_group)
  data=[
   ("9780000000101","Cien años de soledad","Gabriel García Márquez","Novela","Una historia familiar ambientada en Macondo."),
   ("9780000000102","El principito","Antoine de Saint-Exupéry","Literatura","Un relato sobre la amistad y el sentido de la vida."),
   ("9780000000103","Código limpio","Robert C. Martin","Informática","Principios para escribir software mantenible."),
   ("9780000000104","La ciudad y los perros","Mario Vargas Llosa","Novela","Una novela ambientada en un colegio militar."),
   ("9780000000105","Breve historia del tiempo","Stephen Hawking","Ciencia","Una introducción a preguntas fundamentales del universo."),
   ("9780000000106","Fahrenheit 451","Ray Bradbury","Ciencia ficción","Una sociedad donde los libros están prohibidos."),
  ]
  for isbn,titulo,autor,cat,desc in data:
   libro,_=Libro.objects.get_or_create(isbn=isbn,defaults={"titulo":titulo,"autor":autor,"categoria":cat,"descripcion":desc})
   for n in range(1,4):
    Ejemplar.objects.get_or_create(codigo=f"{isbn[-4:]}-{n:02d}",defaults={"libro":libro,"estado":"disponible" if n!=3 else "prestado"})
  self.stdout.write(self.style.SUCCESS("Datos de demostración creados. Usuario admin_biblioteca / AdminDemo123! y lector_demo / LectorDemo123!"))
