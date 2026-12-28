//
//  MatchesViewController.swift
//  MatchDay
//
//  Created by Marwa Awad on 28.12.2026.
//

import UIKit

class MatchesViewController: UIViewController {

    private lazy var headerView: MatchesHeaderView = {
        let view = MatchesHeaderView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private lazy var calenderCollection: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 8
        layout.minimumInteritemSpacing = 8

        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .white
        collectionView.layer.cornerRadius = 15
        collectionView.layer.masksToBounds = true
        collectionView.isScrollEnabled = false
        collectionView.register(WeekCell.self, forCellWithReuseIdentifier: WeekCell.identifier)
        collectionView.dataSource = self
        collectionView.delegate = self
        return collectionView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = Colors.offWhite
        layouts()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
}

private extension MatchesViewController {

    func layouts() {
        [headerView, calenderCollection].forEach { view.addSubview($0) }

        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            calenderCollection.topAnchor.constraint(equalTo: headerView.bottomAnchor),
            calenderCollection.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            calenderCollection.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            calenderCollection.heightAnchor.constraint(equalToConstant: 79)
        ])
    }
}

extension MatchesViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        7
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: WeekCell.identifier, for: indexPath) as? WeekCell else { return UICollectionViewCell() }
        return cell

    }
}
