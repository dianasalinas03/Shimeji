//
//  ShimejiApp.swift
//  Shimeji
//
//  Created by Diana⭐ on 13/04/26.
//

import SwiftUI

@main
struct ShimejiApp: App {
    @State var controlador_general = ControladorAplicacion()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(controlador_general)
        }
    }
}
