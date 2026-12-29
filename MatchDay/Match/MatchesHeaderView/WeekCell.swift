//
//  WeekCell.swift
//  MatchDay
//
//  Created by Marwa Awad on 28.12.2026.
//

import UIKit

class WeekCell: UICollectionViewCell {

    // MARK: - UI Components
    private let dayLabel: UILabel = {
        let label = UILabel()
        label.font = Fonts.dayOfWeek
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = Fonts.weeklyCalenderDate
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // MARK: - Life cycle
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCell()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        dayLabel.text = nil
        dateLabel.text = nil
    }
}

private extension WeekCell {

    func background(isToday: Bool) {
        if isToday {
            contentView.backgroundColor = Colors.blue
            [dayLabel, dateLabel].forEach { $0.tintColor = .white}
        } else {
            contentView.backgroundColor = .white
            [dayLabel, dateLabel].forEach { $0.tintColor = .black}
        }
    }

    func setupCell() {
        [dayLabel, dateLabel].forEach {  contentView.addSubview($0)}

        NSLayoutConstraint.activate([
            dayLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            dayLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            dayLabel.topAnchor.constraint(equalTo: contentView.topAnchor),

            dateLabel.topAnchor.constraint(equalTo: dayLabel.bottomAnchor, constant: 1),
            dateLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            dateLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor)
        ])
    }
}

extension WeekCell {
    static var identifier: String {
        return String(describing: self)
    }
}
// table view, table view sections + calender is today and the full calender to chosse 
