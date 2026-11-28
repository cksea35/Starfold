//
//  MainToolbar.swift
//  Starfold
//
//  Created by Jiawen Sun on 2026/11/12.
//

import StarfoldShared
import SwiftUI

struct MainToolbar: ToolbarContent {
    @Environment(AppViewModel.self) private var appViewModel
    @Environment(\.dimensions) private var dimensions

    let onShowSignIn: () -> Void

    var body: some ToolbarContent {
        ToolbarItem(placement: .navigation) {
            if appViewModel.sessionState == .signedIn {
                AccountMenu(onShowSignIn: onShowSignIn)
            }
        }

        if #available(macOS 26, *) {
            ToolbarSpacer(.flexible)
            clockItem.sharedBackgroundVisibility(.hidden)
        } else {
            clockItem
        }

        ToolbarItem(placement: .primaryAction) {
            settingsLink
        }
    }

    private var clockItem: some ToolbarContent {
        ToolbarItem(placement: .primaryAction) {
            ClockView()
                .padding(.horizontal, dimensions.spaceSmall)
        }
    }

    private var settingsLink: some View {
        SettingsLink {
            Label(String(localized: "toolbar.settings.label"), systemImage: "gearshape")
        }
        .help(Text("toolbar.settings.tooltip"))
    }
}
