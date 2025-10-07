//
//  SceneDelegate.swift
//  dprakhovPW2
//
//  Created by Данил Прахов on 07.10.2025.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // Стандартный код для связанного запуска приложения.
        // 1. Получаем "сцену" - (экран устройства).
        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        // 2. Создаем для неё окно размером с экран.
        let window = UIWindow(windowScene: windowScene)
        
        // 3. Говорим, что главный (корневой) экран в этом окне — это очевидно наш WishMakerViewController.
        window.rootViewController = WishMakerViewController()
        
        // 4. Сохраняем ссылку на это окно и делаем его видимым.
        self.window = window
        window.makeKeyAndVisible()
    }

    // Остальные функции жизненного цикла сцены нам пока не нужны.
    func sceneDidDisconnect(_ scene: UIScene) { }
    func sceneDidBecomeActive(_ scene: UIScene) { }
    func sceneWillResignActive(_ scene: UIScene) { }
    func sceneWillEnterForeground(_ scene: UIScene) { }
    func sceneDidEnterBackground(_ scene: UIScene) { }
}
