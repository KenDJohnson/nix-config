

export def qr []: string -> binary {
    qrrs --terminal $in
}


export def do-in [dir: path, f: closure]: nothing -> any {
    cd $dir
    do --capture-errors $f
}
