# --- herramienta de proyectos de Jitler
_gestor_proyectos() {
    local modo=$1
    shift
    if [ "$1" != "file" ]; then
        echo "Error: Uso correcto: $modo file \"nombre [archivo] [git]\""
        return 1
    fi
    shift
    local contenido=($1)
    local nombre_carpeta=${contenido[0]:-"sin_nombre"}
    local archivo_inicial=${contenido[1]}
    local usar_git=${contenido[2]}

    mkdir -p ~/Documentos/"$nombre_carpeta"
    cd ~/Documentos/"$nombre_carpeta" || return
    [ -n "$archivo_inicial" ] && touch "$archivo_inicial"
    [ "$usar_git" == "git" ] && git init
    if [ "$modo" == "vv" ]; then
        python3 -m venv venv
        source venv/bin/activate
    fi
    [[ "$modo" == "v" || "$modo" == "vv" ]] && code .
}


v() { _gestor_proyectos "v" "$@"; }
vv() { _gestor_proyectos "vv" "$@"; }
file() { _gestor_proyectos "solo_f" "file" "$@"; }
