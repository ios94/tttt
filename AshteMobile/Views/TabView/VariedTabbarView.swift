//
//  VariedTabbarView.swift
//  AshteMobile
//
//  Created by samara on 11.04.2025.
//

import SwiftUI

struct VariedTabbarView: View {
	@AppStorage(AshteL10n.storageKey) private var _language: String = AshteL10n.defaultCode
	
	init() {}
	
	var body: some View {
		Group {
			if #available(iOS 18, *) {
				ExtendedTabbarView()
			} else {
				TabbarView()
			}
		}
		.modifier(AshteRoundedFont())
		.id(_language)
	}
}

private struct AshteRoundedFont: ViewModifier {
	func body(content: Content) -> some View {
		if #available(iOS 16.1, *) {
			content.fontDesign(.rounded)
		} else {
			content
		}
	}
}
