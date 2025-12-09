//
//  ContentView.swift
//  solarApp
//
//  Created by USER922-03 on 29/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State var isCheck:Bool = false
    
    var body: some View {
        ZStack {
            Image("bg3")
                .resizable()
                .ignoresSafeArea()
            Image("m1")
                .resizable()
                .scaledToFit()
                .frame(width: 150)
                .position(x:120 ,y:175)
            Image("m2")
            .resizable()
            .scaledToFit()
            .frame(width: 150)
            .position(x:350 ,y:700)
            Image("m3")
            .resizable()
            .scaledToFit()
            .frame(width: 150)
            .position(x:79 ,y:410)
            Image("m4")
            .resizable()
            .scaledToFit()
            .frame(width: 150)
            .position(x:50 ,y:600)
            Image("m5")
            .resizable()
            .scaledToFit()
            .frame(width: 159)
            .position(x:280 ,y:300)
            Image("m6")
            .resizable()
            .scaledToFit()
            .frame(width: 100)
            .position(x:280 ,y:500)
            VStack{
                Spacer()
                VStack{
                    Text("Hello")
                        .font(.largeTitle)
                        .bold()
                    Text("Welcome to galaxy app")
                        .font(.title)
                    Button(action: {
                        isCheck.toggle()
                    }, label:{
                        Text("Start")
                    })
                    .padding()
                    .background(.pink)
                    .foregroundStyle(.white)
                    .cornerRadius(80)
                    .frame(width: 200)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.white)
                .cornerRadius(12)
            }.padding()
                .fullScreenCover(isPresented: $isCheck, content: {StarList()})
        }
    }
}

#Preview {
    ContentView()
}
