//
//  estado_planetas_desaparecidos.swift
//  Shimeji
//
//  Created by Diana⭐ on 22/04/26.
//

// Archivo: estado_planetas_desaparecidos.swift

class PlanetasDesaparecidos: Estado {
    var contexto: (any MaquinaEstadosGenerica)? = nil
    static let nombre = "Planetas Desaparecidos"
    
    func inicializar() {
        print("--- Entrando a Estado 3: Planetas Desaparecidos ---")
        // entrar al tercer estado,- ejecutar la tercera animacion
    
        contexto?.enviar_peticion(Comando(tipo: .activar_animacion, carga_util: "activar_anim1"))
    }
    
    func actualizar(_ evento: String) {
        if evento == "da_un_saltito" {
            print("--- 3---")
            print("Estado 3: Planetas Desaparecidos. Reiniciando ciclo a Reposo...")
            
            // Regresamos al Estado 1
            contexto?.realizar_cambio_de_estado(a: ReposoAnimacion.nombre)
        }
    }
    
    func finalizar() { }
    func reaccion(estimulo: String) { }
}

