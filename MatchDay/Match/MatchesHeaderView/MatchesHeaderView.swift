//
//  MatchesHeaderView.swift
//  MatchDay
//
//  Created by Marwa Awad on 28.12.2026.
//

import UIKit

class MatchesHeaderView: UIView {
    private lazy var matchDayLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Matchday"
        label.font = Fonts.screenTitle
        label.textColor = .white
        return label
    }()

    private lazy var selectCountryButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.attributedTitle = AttributedString("Egypt", attributes: AttributeContainer([.font: Fonts.chip]))
        config.image = UIImage(systemName: "chevron.down")
        config.preferredSymbolConfigurationForImage = .init(pointSize: 12, weight: .bold)
        config.imagePlacement = .trailing
        config.imagePadding = 8
        config.baseBackgroundColor = Colors.softNavy
        config.baseForegroundColor = .white
        config.cornerStyle = .capsule

        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    private lazy var calendarButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setBackgroundImage(UIImage(named: "Calendar button"), for: .normal)
        return button
    }()

    private lazy var sportsStack: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [
            makeSportButton("Football"),
            makeSportButton("Basketball"),
            makeSportButton("Volleyball")
        ])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.spacing = 8
        stackView.distribution = .fillEqually
        return stackView
    }()

    func makeSportButton(_ title: String) -> UIButton {
        let button = UIButton()
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.setTitleColor(Colors.navy, for: .selected)
        button.titleLabel?.font = Fonts.chip
        button.layer.cornerRadius = 22
        return button
    }


    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = Colors.navy
        setupLayouts()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

private extension MatchesHeaderView {
    func setupLayouts() {
        [matchDayLabel, selectCountryButton, calendarButton, sportsStack].forEach { addSubview($0)}

        NSLayoutConstraint.activate([
            matchDayLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 8),
            matchDayLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),

            calendarButton.centerYAnchor.constraint(equalTo: matchDayLabel.centerYAnchor),
            calendarButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            calendarButton.widthAnchor.constraint(equalToConstant: 44),
            calendarButton.heightAnchor.constraint(equalToConstant: 44),

            selectCountryButton.centerYAnchor.constraint(equalTo: matchDayLabel.centerYAnchor),
            selectCountryButton.trailingAnchor.constraint(equalTo: calendarButton.leadingAnchor, constant: -8),
            selectCountryButton.heightAnchor.constraint(equalToConstant: 44),

            sportsStack.topAnchor.constraint(equalTo: matchDayLabel.bottomAnchor, constant: 14),
            sportsStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            sportsStack.widthAnchor.constraint(equalToConstant: 331),
            sportsStack.heightAnchor.constraint(equalToConstant: 44),
            sportsStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16)
        ])
    }
}
