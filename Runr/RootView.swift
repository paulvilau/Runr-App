//
//  RootView.swift
//  Runr
//
//  Created by Paul Vilau on 06.11.2025.
//

import SwiftUI

struct RootView: View {
    enum Tab {
        case home
        case account
    }

    @State private var selectedTab: Tab = .home
    @State private var showCreateTrack = false

    var body: some View {
        ZStack {
            TabView(selection: $selectedTab) {
                NavigationStack {
                    HomeView()
                }
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(Tab.home)

                NavigationStack {
                    AccountView()
                }
                .tabItem {
                    Label("Account", systemImage: "person.circle")
                }
                .tag(Tab.account)
            }

            VStack {
                Spacer()
                Button {
                    showCreateTrack = true
                } label: {
                    Image(systemName: "plus")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                        .padding(22)
                        .background(
                            Circle()
                                .fill(Color.accentColor)
                                .shadow(radius: 6)
                        )
                }
                .padding(.bottom, 20)
            }
            .ignoresSafeArea(edges: .bottom)
        }
        .sheet(isPresented: $showCreateTrack) {
            CreateTrackView()
        }
    }
}

#Preview {
    RootView()
        .environmentObject(LocationManager())
}


