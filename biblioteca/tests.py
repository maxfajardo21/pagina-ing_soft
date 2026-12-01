from django.test import TestCase
from django.contrib.auth.models import User
from biblioteca.forms import RegistroForm, rut_valido, normalizar_telefono
from biblioteca.models import PerfilLector

class ValidacionesChileTests(TestCase):
    def test_rut_correcto(self):
        self.assertTrue(rut_valido("12.345.678-5"))
    def test_rut_incorrecto(self):
        self.assertFalse(rut_valido("12.345.678-9"))
    def test_telefono_normalizado(self):
        self.assertEqual(normalizar_telefono("+56 9 1234 5678"), "+56912345678")
    def test_registro_completo(self):
        data={"nombres":"María José","apellidos":"Pérez Soto","rut":"12.345.678-5",
              "telefono":"+56 9 1234 5678","username":"mariajose","email":"maria@example.cl",
              "password":"ClaveFuerte!2026","password2":"ClaveFuerte!2026"}
        form=RegistroForm(data)
        self.assertTrue(form.is_valid(),form.errors)
        user=form.save()
        self.assertTrue(PerfilLector.objects.filter(usuario=user,rut="12345678-5").exists())
    def test_rut_duplicado(self):
        user=User.objects.create_user("persona",password="ClaveFuerte!2026")
        PerfilLector.objects.create(usuario=user,nombres="Persona",apellidos="Prueba",rut="12345678-5",telefono="+56912345678")
        data={"nombres":"Otra","apellidos":"Persona","rut":"12.345.678-5",
              "telefono":"+56912345678","username":"otra_persona","email":"otra@example.cl",
              "password":"ClaveFuerte!2026","password2":"ClaveFuerte!2026"}
        form=RegistroForm(data)
        self.assertFalse(form.is_valid())
        self.assertIn("rut",form.errors)
