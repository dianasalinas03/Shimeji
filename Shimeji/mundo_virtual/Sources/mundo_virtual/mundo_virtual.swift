import Foundation

/// Bundle for the mundo_virtual project
public let mundoVirtual = Bundle.module

public let escenario_planeta = "planetario/scene"

public let planetas = [
    "planetario/scene",
    "planetario/scene",
    "planetario/scene",
    "planetario/scene",
    "planetario/scene",
    
    
]

enum Notificaciones{
    case da_un_salto
}

let Notificacion: [Notificaciones: String] = [
    Notificaciones.da_un_salto: "da_un_salto"
]
