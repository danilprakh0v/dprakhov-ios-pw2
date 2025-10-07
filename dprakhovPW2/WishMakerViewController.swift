//
//  WishMakerViewController.swift
//  dprakhovPW2
//
//  Created by Данил Прахов on 07.10.2025.
//

import UIKit

final class WishMakerViewController: UIViewController {
    
    // MARK: - State Properties
    
    // Переменные для хранения начального цвета.
    // Приложение должно где-то "помнить" эти значения.
    private var redComponent: CGFloat = 0.196
    private var greenComponent: CGFloat = 0.678
    private var blueComponent: CGFloat = 0.8

    // MARK: - UI Elements

    // lazy var, чтобы элемент создавался только в момент первого обращения к нему.
    private lazy var logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "WishMakerLogo") // Имя должно точно совпадать с именем внутри Assets!
        imageView.contentMode = .scaleAspectFit // Сохраняет пропорции картинки.
        imageView.translatesAutoresizingMaskIntoConstraints = false // Обязательная строка для Auto Layout'а.
        return imageView
    }()
    
    private lazy var descriptionLabel: UILabel = {
        let label = UILabel()
        
        // Разделяем два отдельных текст.
        let fullText = "This wonderful app can make your wishes come true!\nLet's start with the first wish: may it change its background color according to your desire!"
        let boldPart = "This wonderful app can make your wishes come true!"
        
        // Задаём два разных шрифта.
        let regularFont = UIFont.systemFont(ofSize: 24, weight: .regular)
        let boldFont = UIFont.systemFont(ofSize: 26, weight: .bold)
        
        // Создаём "умную" строку.
        let attributedString = NSMutableAttributedString(string: fullText, attributes: [.font: regularFont])
        // Находим, где находится жирная часть.
        let boldRange = (fullText as NSString).range(of: boldPart)
        // И применяем к этой части жирный шрифт.
        attributedString.addAttribute(.font, value: boldFont, range: boldRange)
        
        label.attributedText = attributedString
        label.textColor = .white
        label.textAlignment = .center
        label.numberOfLines = 0 // Чтобы текст мог переноситься на иное количество строк.
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // Лейбл для анимации. Изначально он невидимый (alpha = 0.0).
    private lazy var tadahLabel: UILabel = {
        let label = UILabel()
        label.text = "Ta-Dah!"
        label.font = UIFont.systemFont(ofSize: 36, weight: .heavy)
        label.textColor = .white
        label.textAlignment = .center
        label.alpha = 0.0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // Создаём три кастомных слайдера.
    private let redSlider = CustomSlider(title: "Red", min: 0, max: 1)
    private let greenSlider = CustomSlider(title: "Green", min: 0, max: 1)
    private let blueSlider = CustomSlider(title: "Blue", min: 0, max: 1)

    // UIStackView — очень удобная штука для расположения элементов в ряд.
    // Он сам расставит слайдеры друг под другом.
    private lazy var slidersStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [redSlider, greenSlider, blueSlider])
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        // Делаем фон белым и скругляю углы, как в дизайне.
        stackView.backgroundColor = .white
        stackView.layer.cornerRadius = 24
        stackView.clipsToBounds = true
        
        // Добавляем внутренние отступы, чтобы слайдеры не прилипали к краям.
        stackView.isLayoutMarginsRelativeArrangement = true
        stackView.layoutMargins = UIEdgeInsets(top: 24, left: 24, bottom: 24, right: 24)
        return stackView
    }()

    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureUI()
        setupSliderActions()
        setupInitialValues()
    }

    // MARK: - Private Methods
    
    // Устанавливаем начальные значения для слайдеров и цвета.
    private func setupInitialValues() {
        redSlider.slider.value = Float(redComponent)
        greenSlider.slider.value = Float(greenComponent)
        blueSlider.slider.value = Float(blueComponent)
        updateBackgroundColor()
    }
    
    // Здесь настраивается вся интерактивность.
    private func setupSliderActions() {
        // Подписываемся на событие valueChanged из моего CustomSlider.
        // Это будет менять цвет фона в реальном времени, по мере движения ползунка.
        redSlider.valueChanged = { [weak self] value in
            self?.redComponent = CGFloat(value)
            self?.updateBackgroundColor()
        }
        greenSlider.valueChanged = { [weak self] value in
            self?.greenComponent = CGFloat(value)
            self?.updateBackgroundColor()
        }
        blueSlider.valueChanged = { [weak self] value in
            self?.blueComponent = CGFloat(value)
            self?.updateBackgroundColor()
        }
        
        // А здесь я добавляю "слушателя" на событие отпускания пальца.
        // Это нужно для запуска анимации - "Ta-Dah!".
        [redSlider, greenSlider, blueSlider].forEach {
            $0.slider.addTarget(self, action: #selector(showTadahAnimation), for: [.touchUpInside, .touchUpOutside])
        }
    }
    
    // Центральная функция для обновления цвета.
    private func updateBackgroundColor() {
        let newColor = UIColor(red: redComponent, green: greenComponent, blue: blueComponent, alpha: 1.0)
        view.backgroundColor = newColor
        
        // Также обновляем цвет полосок у всех слайдеров.
        [redSlider, greenSlider, blueSlider].forEach {
            $0.setSliderColor(color: newColor)
        }
    }
    
    // Функция анимации.
    @objc private func showTadahAnimation() {
        // Проверка, чтобы анимация не запускалась повторно, пока она идет.
        guard tadahLabel.alpha == 0.0 else { return }
        
        // Анимация появления. Длится 0.3 секунды.
        UIView.animate(withDuration: 0.3, animations: {
            self.tadahLabel.alpha = 1.0
        }) { _ in
            // Этот код выполнится ПОСЛЕ завершения первой анимации.
            // Ждем 1 секунду.
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                // И запускаем анимацию исчезновения.
                UIView.animate(withDuration: 0.5) {
                    self.tadahLabel.alpha = 0.0
                }
            }
        }
    }
    
    // Вся верстка собрана здесь.
    private func configureUI() {
        // Сначала обязательно добавляю все элементы на view.
        view.addSubview(logoImageView)
        view.addSubview(descriptionLabel)
        view.addSubview(tadahLabel)
        view.addSubview(slidersStackView)
        
        // Моя рабочая верстка для верхней части с "магическими" отрицательными числами.
        // Работает, потому что SVG имеет большой пустой холст.
        NSLayoutConstraint.activate([
            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -310),
            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoImageView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.95),
            logoImageView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.95)
        ])
        
        NSLayoutConstraint.activate([
            descriptionLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: -340),
            descriptionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            descriptionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
        
        // А вот верстка для нижней части — "Ta-Dah!" и слайдеров.
        // Она привязана к низу экрана, чтобы не конфликтовать с верхней частью.
        NSLayoutConstraint.activate([
            tadahLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            // Ставлю "Ta-Dah!" над блоком слайдеров.
            tadahLabel.bottomAnchor.constraint(equalTo: slidersStackView.topAnchor, constant: -40)
        ])
        
        NSLayoutConstraint.activate([
            slidersStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            slidersStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            // Прижимаем сам блок слайдеров к низу экрана.
            slidersStackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -40)
        ])
    }
}
