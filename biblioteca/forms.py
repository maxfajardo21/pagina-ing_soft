import re
from django import forms
from django.contrib.auth.models import User
from django.contrib.auth.password_validation import validate_password
from django.core.exceptions import ValidationError
from .models import PerfilLector, Libro, Ejemplar, Resena, Multa
from .models import Multa, Prestamo

def normalizar_rut(valor):
    return re.sub(r"[^0-9kK]", "", valor).upper()

def rut_valido(valor):
    rut = normalizar_rut(valor)
    if len(rut) < 2:
        return False
    cuerpo, dv = rut[:-1], rut[-1]
    if not cuerpo.isdigit() or len(cuerpo) > 8 or len(cuerpo) < 7:
        return False
    suma, factor = 0, 2
    for digito in reversed(cuerpo):
        suma += int(digito) * factor
        factor = 2 if factor == 7 else factor + 1
    resto = 11 - (suma % 11)
    esperado = "0" if resto == 11 else "K" if resto == 10 else str(resto)
    return dv == esperado

def formatear_rut(valor):
    rut = normalizar_rut(valor)
    return f"{rut[:-1]}-{rut[-1:]}" if len(rut) > 1 else rut

def normalizar_telefono(valor):
    return re.sub(r"[\s().-]", "", valor)

class RegistroForm(forms.Form):
    nombres = forms.CharField(label="Nombres", max_length=80)
    apellidos = forms.CharField(label="Apellidos", max_length=100)
    rut = forms.CharField(label="RUT", max_length=15, help_text="Ejemplo: 12.345.678-5")
    telefono = forms.CharField(label="Teléfono chileno", max_length=20, help_text="Ejemplo: +56 9 1234 5678")
    username = forms.CharField(label="Nombre de usuario", max_length=30)
    email = forms.EmailField(label="Correo electrónico")
    password = forms.CharField(label="Contraseña", widget=forms.PasswordInput)
    password2 = forms.CharField(label="Confirmar contraseña", widget=forms.PasswordInput)

    def clean_nombres(self):
        valor = " ".join(self.cleaned_data["nombres"].split())
        if not re.fullmatch(r"[A-Za-zÁÉÍÓÚÜÑáéíóúüñ' -]{2,80}", valor):
            raise ValidationError("Ingresa nombres válidos, usando solo letras, espacios o guion.")
        return valor

    def clean_apellidos(self):
        valor = " ".join(self.cleaned_data["apellidos"].split())
        if not re.fullmatch(r"[A-Za-zÁÉÍÓÚÜÑáéíóúüñ' -]{2,100}", valor):
            raise ValidationError("Ingresa apellidos válidos, usando solo letras, espacios o guion.")
        return valor
    def clean_rut(self):
            rut_ingresado = self.cleaned_data.get("rut", "")
            rut_limpio = rut_ingresado.replace(".", "").strip()

            valor = formatear_rut(rut_limpio) 
            if PerfilLector.objects.filter(rut=valor).exists():
                raise ValidationError("Ya existe una cuenta registrada con este RUT.")

            return valor
    def clean_telefono(self):
        valor = normalizar_telefono(self.cleaned_data["telefono"])
        if not re.fullmatch(r"(?:\+?56)?9\d{8}", valor):
            raise ValidationError("Ingresa un celular chileno válido. Ejemplo: +56 9 1234 5678.")
        if valor.startswith("9"):
            valor = "+56" + valor
        elif valor.startswith("56"):
            valor = "+" + valor
        return valor

    def clean_username(self):
        valor = self.cleaned_data["username"].strip()
        if not re.fullmatch(r"[A-Za-z0-9_.-]{4,30}", valor):
            raise ValidationError("El usuario debe tener entre 4 y 30 caracteres: letras, números, punto, guion o guion bajo.")
        if User.objects.filter(username__iexact=valor).exists():
            raise ValidationError("Ese nombre de usuario ya está registrado.")
        return valor

    def clean_email(self):
        valor = self.cleaned_data["email"].strip().lower()
        if User.objects.filter(email__iexact=valor).exists():
            raise ValidationError("Ya existe una cuenta con ese correo electrónico.")
        return valor

    def clean(self):
            datos = super().clean()
            clave = datos.get("password")
            confirmacion = datos.get("password2")

            if clave and confirmacion and clave != confirmacion:
                self.add_error("password2", "Las contraseñas no coinciden.")

            if clave:
                usuario_temporal = User(
                    username=datos.get("username", ""),
                    email=datos.get("email", ""),
                    first_name=datos.get("nombres", ""),
                    last_name=datos.get("apellidos", ""),
                )
                try:
                    validate_password(clave, user=usuario_temporal)
                except ValidationError as error:
                    self.add_error("password", error)
            return datos

    def save(self):
        usuario = User.objects.create_user(
            username=self.cleaned_data["username"],
            email=self.cleaned_data["email"],
            password=self.cleaned_data["password"],
            first_name=self.cleaned_data["nombres"],
            last_name=self.cleaned_data["apellidos"],
        )
        PerfilLector.objects.create(
            usuario=usuario,
            nombres=self.cleaned_data["nombres"],
            apellidos=self.cleaned_data["apellidos"],
            rut=self.cleaned_data["rut"],
            telefono=self.cleaned_data["telefono"],
        )
        return usuario

class LibroForm(forms.ModelForm):
    class Meta:
        model = Libro
        fields = ["isbn","titulo","autor","categoria","editorial","año","descripcion","activo","imagen"]
    def clean_isbn(self):
        valor = self.cleaned_data["isbn"].strip().replace("-", "")
        if not re.fullmatch(r"\d{10}(\d{3})?", valor):
            raise ValidationError("El ISBN debe tener 10 o 13 dígitos.")
        return valor
    def clean_anio(self):
        anio = self.cleaned_data.get("anio")
        if anio and (anio < 1000 or anio > 2100):
            raise ValidationError("Ingresa un año válido.")
        return anio

class EjemplarForm(forms.ModelForm):
    class Meta:
        model = Ejemplar
        fields = ["libro","codigo","estado","ubicacion","observacion"]
    def clean_codigo(self):
        valor = self.cleaned_data["codigo"].strip().upper()
        qs = Ejemplar.objects.filter(codigo__iexact=valor)
        if self.instance.pk:
            qs = qs.exclude(pk=self.instance.pk)
        if qs.exists():
            raise ValidationError("Ya existe un ejemplar con ese código.")
        return valor

class ResenaForm(forms.ModelForm):
    class Meta:
        model = Resena
        fields = ["puntuacion","comentario"]
    def clean_comentario(self):
        valor = self.cleaned_data["comentario"].strip()
        if len(valor) < 15:
            raise ValidationError("La reseña debe tener al menos 15 caracteres.")
        if len(valor.split()) < 3:
            raise ValidationError("Escribe una opinión un poco más completa.")
        return valor

class MultaForm(forms.ModelForm):
    class Meta:
        model = Multa
        fields = ['lector', 'prestamo', 'motivo', 'monto']

def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['prestamo'].queryset = Prestamo.objects.filter(devolucion__isnull=True)
        if 'lector' in self.data:
            try:
                lector_id = int(self.data.get('lector'))
                self.fields['prestamo'].queryset = Prestamo.objects.filter(lector_id=lector_id)
            except (ValueError, TypeError):
                pass
        elif self.instance and self.instance.pk and self.instance.lector:
            self.fields['prestamo'].queryset = Prestamo.objects.filter(lector=self.instance.lector)
        else:
            self.fields['prestamo'].queryset = Prestamo.objects.none()