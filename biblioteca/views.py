from datetime import date, timedelta
from django.contrib import messages
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required, user_passes_test
from django.contrib.auth.models import Group, User
from django.core.paginator import Paginator
from django.db import transaction
from django.db.models import Q
from django.shortcuts import get_object_or_404, redirect, render
from django.utils import timezone
from .forms import EjemplarForm, LibroForm, MultaForm, RegistroForm, ResenaForm
from .models import Auditoria, Ejemplar, Libro, Multa, Prestamo, Resena, Reserva


def es_admin(user):
    return user.is_authenticated and (user.is_superuser or user.groups.filter(name="Administrador").exists())

def ip(request): 
    return request.META.get("REMOTE_ADDR")

def inicio(request):
    destacados = Libro.objects.filter(activo=True).prefetch_related("ejemplares", "resenas")[:3]
    return render(request, "biblioteca/inicio.html", {
        "libros_total": Libro.objects.filter(activo=True).count(),
        "prestamos_total": Prestamo.objects.filter(estado="activo").count(),
        "lectores_total": User.objects.filter(is_active=True).count(),
        "destacados": destacados
    })

def ingresar(request):
    if request.method == "POST":
        usuario = request.POST.get("username", "").strip()
        clave = request.POST.get("password", "")
        rol = request.POST.get("rol", "lector")
        user = authenticate(request, username=usuario, password=clave)
        if user is None:
            messages.error(request, "Usuario o contraseña incorrectos.")
        elif rol == "admin" and not es_admin(user):
            messages.error(request, "Esta cuenta no tiene permisos de administrador.")
        elif rol == "lector" and es_admin(user):
            messages.error(request, "Selecciona el acceso de administrador para esta cuenta.")
        else:
            login(request, user)
            return redirect("panel_admin" if es_admin(user) else "mi_cuenta")
    return redirect("inicio")

def registrar(request):
    if request.method == "POST":
        form = RegistroForm(request.POST)
        if form.is_valid():
            user = form.save()
            grupo, _ = Group.objects.get_or_create(name="Lector")
            user.groups.add(grupo)
            login(request, user)
            messages.success(request, "Tu cuenta fue creada correctamente.")
            return redirect("mi_cuenta")
        for error in form.errors.values():
            messages.error(request, " ".join(error))
    return redirect("inicio")

@login_required
def salir(request):
    logout(request)
    return redirect("inicio")

def catalogo(request):
    busqueda = request.GET.get('q', '')
    categoria_seleccionada = request.GET.get('categoria', '')

    libros = Libro.objects.filter(activo=True)

    if busqueda:
        libros = libros.filter(titulo__icontains=busqueda) | libros.filter(autor__icontains=busqueda)

    if categoria_seleccionada and categoria_seleccionada != "Todas las categorías":
        libros = libros.filter(categoria=categoria_seleccionada)

    # Paginacion 
    paginator = Paginator(libros, 6)
    page_number = request.GET.get('page')
    libros_paginados = paginator.get_page(page_number)

    categorias = Libro.objects.values_list('categoria', flat=True).distinct()

    context = {
        'libros': libros_paginados,
        'q': busqueda,
        'categoria': categoria_seleccionada,
        'categorias': categorias,
    }
    return render(request, 'biblioteca/catalogo.html', context)

def detalle_libro(request, pk):
    libro = get_object_or_404(Libro, pk=pk)
    resenas = libro.resenas.all()
    
    context = {
        'libro': libro,
        'resenas': resenas,
    }
    return render(request, 'biblioteca/detalle.html', context)

@login_required
def reservar(request, pk):
    libro = get_object_or_404(Libro, pk=pk, activo=True)
    
    if request.method == "POST":
        if Reserva.objects.filter(lector=request.user, libro=libro, estado__in=["espera", "disponible"]).exists():
            messages.warning(request, "Ya tienes una reserva activa para este libro.")
        else:
            Reserva.objects.create(lector=request.user, libro=libro)
            messages.success(request, "¡Reserva registrada con éxito!")
            
    return redirect("detalle_libro", pk=pk)

@login_required
def crear_resena(request, pk):
    libro = get_object_or_404(Libro, pk=pk)
    
    if Resena.objects.filter(libro=libro, lector=request.user).exists():
        messages.warning(request, "Ya has publicado una reseña para este libro.")
        return redirect("detalle_libro", pk=pk)

    if request.method == "POST":
        form = ResenaForm(request.POST)
        if form.is_valid():
            resena = form.save(commit=False)
            resena.libro = libro
            resena.lector = request.user
            resena.save()
            messages.success(request, "¡Tu reseña ha sido publicada con éxito!")
            return redirect("detalle_libro", pk=pk)
    else:
        form = ResenaForm()

    return render(request, "biblioteca/formulario.html", {"form": form, "titulo": f"Escribir reseña para {libro.titulo}"})

@login_required
def mi_cuenta(request):
    return render(request, "biblioteca/mi_cuenta.html", {
        "prestamos": Prestamo.objects.filter(lector=request.user, estado="activo").select_related("ejemplar__libro"),
        "reservas": Reserva.objects.filter(lector=request.user).exclude(estado="cancelada"),
        "multas": Multa.objects.filter(lector=request.user, pagada=False)
    })

@login_required
@user_passes_test(es_admin)
def panel_admin(request):
    libros = Libro.objects.all()
    ejemplares = Ejemplar.objects.count()
    disponibles = Ejemplar.objects.filter(estado="disponible").count()
    prestamos = Prestamo.objects.filter(estado="activo")
    reservas_pendientes = Reserva.objects.filter(estado="pendiente")
    multas = Multa.objects.filter(pagada=False)

    context = {
        'libros': libros,
        'total_libros': libros.count(),
        'ejemplares': ejemplares,
        'disponibles': disponibles,
        'prestamos': prestamos,
        'reservas_pendientes': reservas_pendientes,
        'multas': multas,
    }
    return render(request, "biblioteca/admin_panel.html", context)

@login_required
@user_passes_test(es_admin)
def inventario_view(request):
    query = request.GET.get('q', '')
    if query:
        libros = Libro.objects.filter(
            Q(titulo__icontains=query) | 
            Q(autor__icontains=query) | 
            Q(isbn__icontains=query)
        )
    else:
        libros = Libro.objects.all()
        
    return render(request, 'biblioteca/inventario.html', {'libros': libros, 'q': query})

@login_required
@user_passes_test(es_admin)
def crear_libro(request):
    form = LibroForm(request.POST or None)
    if request.method == "POST" and form.is_valid():
        obj = form.save()
        Auditoria.objects.create(actor=request.user, accion="Crear libro", detalle=obj.titulo, ip=ip(request))
        messages.success(request, "Libro agregado.")
        return redirect("inventario")
    return render(request, "biblioteca/formulario.html", {"form": form, "titulo": "Agregar libro"})

@login_required
@user_passes_test(es_admin)
def editar_libro(request, pk):
    libro = get_object_or_404(Libro, pk=pk)
    if request.method == "POST":
        form = LibroForm(request.POST, instance=libro)
        if form.is_valid():
            form.save()
            messages.success(request, f"¡El libro '{libro.titulo}' se actualizó correctamente!")
            return redirect('inventario')
    else:
        form = LibroForm(instance=libro)
    
    return render(request, "biblioteca/formulario.html", {"form": form, "titulo": f"Editar libro: {libro.titulo}"})

@login_required
@user_passes_test(es_admin)
def crear_ejemplar(request):
    form = EjemplarForm(request.POST or None)
    if request.method == "POST" and form.is_valid():
        obj = form.save()
        Auditoria.objects.create(actor=request.user, accion="Crear ejemplar", detalle=obj.codigo, ip=ip(request))
        messages.success(request, "Ejemplar agregado al inventario.")
        return redirect("inventario")
    return render(request, "biblioteca/formulario.html", {"form": form, "titulo": "Agregar ejemplar"})

@login_required
@user_passes_test(es_admin)
def editar_ejemplar(request, pk):
    obj = get_object_or_404(Ejemplar, pk=pk)
    form = EjemplarForm(request.POST or None, instance=obj)
    if request.method == "POST" and form.is_valid():
        obj = form.save()
        Auditoria.objects.create(actor=request.user, accion="Modificar ejemplar", detalle=f"{obj.codigo}: {obj.estado}", ip=ip(request))
        messages.success(request, "Inventario actualizado.")
        return redirect("inventario")
    return render(request, "biblioteca/formulario.html", {"form": form, "titulo": "Modificar ejemplar"})

@login_required
@user_passes_test(es_admin)
def crear_multa(request):
    form = MultaForm(request.POST or None)
    if request.method == "POST" and form.is_valid():
        obj = form.save()
        Auditoria.objects.create(
            actor=request.user,
            accion="Emitir multa",
            detalle=f"Usuario {obj.lector_id}: ${obj.monto} - {obj.motivo}",
            ip=ip(request)
        )
        messages.success(request, "Multa registrada.")
        return redirect("panel_admin")
    return render(request, "biblioteca/formulario.html", {"form": form, "titulo": "Registrar multa o sanción"})

@login_required
@user_passes_test(es_admin)
@transaction.atomic
def devolver(request, pk):
    if request.method == "POST":
        p = get_object_or_404(Prestamo.objects.select_for_update(), pk=pk, estado="activo")
        
        p.estado = "devuelto"
        p.devolucion = timezone.now()
        p.save()
        
        e = p.ejemplar
        estado = request.POST.get("estado_ejemplar", "disponible")
        if estado not in dict(Ejemplar.ESTADOS):
            estado = "disponible"
            
        e.estado = estado
        e.save()
        
        if estado == "danado":
            Multa.objects.create(
                lector=p.lector,
                prestamo=p,
                motivo="Ejemplar devuelto dañado; revisar sanción aplicada.",
                monto=5000
            )
            
        Auditoria.objects.create(
            actor=request.user,
            accion="Registrar devolución",
            detalle=f"Préstamo {p.pk}; estado del ejemplar: {estado}",
            ip=ip(request)
        )
        messages.success(request, "¡Devolución registrada con éxito! El ejemplar ha sido actualizado.")
    return redirect("panel_admin")

@user_passes_test(es_admin)
def aceptar_reserva(request, pk):
    reserva = get_object_or_404(Reserva, pk=pk, estado="pendiente")
    
    ejemplar = Ejemplar.objects.filter(libro=reserva.libro, estado="disponible").first()
    
    if not ejemplar:
        messages.error(request, "No hay ejemplares disponibles para aprobar este préstamo.")
        return redirect("panel_admin")
    
    Prestamo.objects.create(
        lector=reserva.lector,
        ejemplar=ejemplar,
        registrado_por=request.user,
        vencimiento=date.today() + timedelta(days=7)
    )
    
    ejemplar.estado = "prestado"
    ejemplar.save()
    
    reserva.estado = "aprobada"
    reserva.save()
    
    messages.success(request, f"¡Préstamo aprobado para {reserva.lector.username}!")
    return redirect("panel_admin")