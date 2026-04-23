//
//  extension_Scene.swift
//  mundo_virtual
//
//  Created by Diana⭐ on 17/04/26.
//
import RealityKit
import SwiftUI

extension RealityKit.Scene{
    func enviar_notificacion(_ nombre: String){
        let nombre_notification = Notification.Name ("RealityKit.NotificationTrigger")
        let informacion_general: [String: Any] = [
            "RealityKit.NotificationTrigger.Scene": Self.self,
            "RealityKit.NotificationTrigger.Identifier": nombre
        ]
        NotificationCenter.default.post(name: nombre_notification, object: nil, userInfo: informacion_general)
    }
    
}
