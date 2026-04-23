//
//  estado_salto.swift
//  Shimeji
//
//  Created by Diana⭐ on 22/04/26.
//
class SaltoAnimacion: Estado {
    var contexto: (any MaquinaEstadosGenerica)? = nil
    static let nombre = "Salto"

    func inicializar() {
        print("--- Entrando a Estado 2: Salto ---")
        // al entrar al estado de salto, ejecutamos la animacióo de salto

        contexto?.enviar_peticion(Comando(tipo: .activar_animacion, carga_util: "da_un_saltito"))
    }
    
    func actualizar(_ evento: String) {
        if evento == "da_un_saltito" {
            print("--- 2 ---")
            print("salto detectado: cambiando a estado Planetas Desaparecidos (Estado 3)")
            
            // cambiamos al estado 3
            contexto?.realizar_cambio_de_estado(a: PlanetasDesaparecidos.nombre)
        }
    }
    
    func finalizar() { }
    func reaccion(estimulo: String) { }
}
