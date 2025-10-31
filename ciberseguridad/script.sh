#!/bin/bash

# Script bash de prueba
# Este es un script de ejemplo con varias funcionalidades

# Colores para output más legible
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Función para mostrar mensajes de información
info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

# Función para mostrar mensajes de éxito
success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

# Función para mostrar mensajes de advertencia
warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Función para mostrar mensajes de error
error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Función de ayuda
mostrar_ayuda() {
    echo "Uso: $0 [OPCIONES]"
    echo "Script bash de prueba con varias funcionalidades"
    echo ""
    echo "Opciones:"
    echo "  -h, --help     Mostrar esta ayuda"
    echo "  -v, --version  Mostrar versión"
    echo "  -t, --test     Ejecutar pruebas"
    echo "  -i, --info     Mostrar información del sistema"
}

# Función para mostrar versión
mostrar_version() {
    echo "Script de Prueba v1.0"
    echo "Creado como ejemplo de script bash"
}

# Función para verificar dependencias
verificar_dependencias() {
    local deps=("ls" "date" "whoami" "uname")
    local todas_ok=true
    
    info "Verificando dependencias..."
    
    for dep in "${deps[@]}"; do
        if command -v "$dep" &> /dev/null; then
            success "✓ $dep encontrado"
        else
            error "✗ $dep no encontrado"
            todas_ok=false
        fi
    done
    
    if [ "$todas_ok" = false ]; then
        error "Faltan algunas dependencias"
        exit 1
    fi
}

# Función para obtener información del sistema
obtener_info_sistema() {
    info "=== INFORMACIÓN DEL SISTEMA ==="
    echo "Usuario: $(whoami)"
    echo "Sistema: $(uname -s)"
    echo "Kernel: $(uname -r)"
    echo "Arquitectura: $(uname -m)"
    echo "Directorio actual: $(pwd)"
    echo "Fecha: $(date)"
    echo "Shell: $SHELL"
}

# Función principal de pruebas
ejecutar_pruebas() {
    info "=== EJECUTANDO PRUEBAS ==="
    
    # Prueba de variables
    local nombre="Script Bash"
    local version="1.0"
    success "Variables: $nombre v$version"
    
    # Prueba de arrays
    local frutas=("manzana" "banana" "naranja" "uva")
    info "Array de frutas:"
    for fruta in "${frutas[@]}"; do
        echo "  - $fruta"
    done
    
    # Prueba de condicionales
    local numero=42
    if [ $numero -gt 10 ]; then
        success "El número $numero es mayor que 10"
    else
        warning "El número $numero es menor o igual que 10"
    fi
    
    # Prueba de case
    local opcion="test"
    case $opcion in
        "test")
            success "Case: Opción de prueba seleccionada"
            ;;
        "info")
            info "Case: Opción de información seleccionada"
            ;;
        *)
            warning "Case: Opción desconocida"
            ;;
    esac
    
    # Prueba de funciones matemáticas
    local a=15
    local b=3
    local suma=$((a + b))
    local multiplicacion=$((a * b))
    info "Operaciones matemáticas:"
    echo "  $a + $b = $suma"
    echo "  $a * $b = $multiplicacion"
    
    # Prueba de manejo de archivos
    local archivo_temporal="/tmp/test_bash_script_$$"
    info "Creando archivo temporal: $archivo_temporal"
    echo "Este es un archivo de prueba creado el $(date)" > "$archivo_temporal"
    
    if [ -f "$archivo_temporal" ]; then
        success "Archivo temporal creado exitosamente"
        info "Contenido del archivo:"
        cat "$archivo_temporal"
        # Limpiar
        rm "$archivo_temporal"
        success "Archivo temporal eliminado"
    else
        error "Error al crear archivo temporal"
    fi
}

# Función principal
main() {
    info "Iniciando script de prueba..."
    
    # Verificar dependencias
    verificar_dependencias
    
    # Procesar argumentos
    case "${1:-}" in
        -h|--help)
            mostrar_ayuda
            exit 0
            ;;
        -v|--version)
            mostrar_version
            exit 0
            ;;
        -i|--info)
            obtener_info_sistema
            exit 0
            ;;
        -t|--test)
            ejecutar_pruebas
            exit 0
            ;;
        "")
            # Sin argumentos, ejecutar todo
            obtener_info_sistema
            echo ""
            ejecutar_pruebas
            ;;
        *)
            error "Opción desconocida: $1"
            echo ""
            mostrar_ayuda
            exit 1
            ;;
    esac
    
    success "Script completado exitosamente!"
}

# Manejo de señales
trap 'error "Script interrumpido por el usuario"; exit 1' INT TERM

# Ejecutar función principal
main "$@"