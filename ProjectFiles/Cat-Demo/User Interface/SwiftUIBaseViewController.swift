//
//  SwiftUIBasdeViewController.swift
//  Cat-Demo
//
//  Created by Prasad Kukkala on 4/30/26.
//

import UIKit
import SwiftUI

class SwiftUIBaseViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //Load SwiftUI View hirarchy
        let swiftUIView = CatBreedListView()
        let hostingViewController = UIHostingController(rootView: swiftUIView)
        addChild(hostingViewController)
        view.addSubview(hostingViewController.view)
        
        hostingViewController.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            hostingViewController.view.topAnchor.constraint(equalTo: view.topAnchor),
            hostingViewController.view.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            hostingViewController.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            hostingViewController.view.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        hostingViewController.didMove(toParent: self)
    }
}
