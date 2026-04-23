//
//  estado_reposo.swift
//  Shimeji
//
//  Created by Diana⭐ on 22/04/26.
//

// Archivo: estado_reposo.swift

class ReposoAnimacion: Estado {
    var contexto: (any MaquinaEstadosGenerica)? = nil
    static let nombre: String = "Reposo"

    func inicializar() {
        print("--- Entrando a Estado 1: Reposo ---")
        // al entrar a reposo, se asegura que este la rotacion infinita
        // notificacion para  Identifier "rotacion_infinit"en rc pro
        contexto?.enviar_peticion(Comando(tipo: .activar_animacion, carga_util: "rotacion_infinit"))
    }
    
    func actualizar(_ evento: String) {
        if evento == "da_un_saltito" {
         
            print("--- 1 ---")
            print("hola mundo porque estan pulsando el boton cerrar")
            
            // cambiamos al Estado 2
            contexto?.realizar_cambio_de_estado(a: SaltoAnimacion.nombre)
        }
    }
    
    func finalizar() { }
    func reaccion(estimulo: String) { }
}
