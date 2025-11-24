import Foundation

struct Graphic: Identifiable {
    let id = UUID()
    let name: String
    var children: [Graphic]?
}
import Foundation

struct Canvas: Identifiable {
    let id = UUID()
    let name: String
    var graphics: [Graphic]
}
let canvases: [Canvas] = [

    Canvas(name: "Main", graphics: [
        Graphic(name: "Rectangle", children: nil),
        Graphic(name: "Oval", children: nil),
        Graphic(name: "Group", children: [
            Graphic(name: "Rectangle", children: nil),
            Graphic(name: "Rectangle", children: nil),
            Graphic(name: "Oval", children: nil)
        ]),
        Graphic(name: "Group", children: nil)
    ]),

    Canvas(name: "Highlights", graphics: [
        Graphic(name: "Triangle", children: nil),
        Graphic(name: "Triangle", children: nil)
    ]),

    Canvas(name: "Version 2", graphics: [
        Graphic(name: "Rectangle", children: nil),
        Graphic(name: "Oval", children: nil),
        Graphic(name: "Triangle", children: nil)
    ])
]
import SwiftUI

struct GraphicsListView: View {

    var canvases: [Canvas]

    var body: some View {
        List {
            ForEach(canvases) { canvas in
                Section(header: Text(canvas.name)) {
                    OutlineGroup(canvas.graphics, children: \.children) { graphic in
                        GraphicRow(graphic: graphic)
                    }
                }
            }
        }
        .listStyle(SidebarListStyle())
    }
}
struct GraphicRow: View {
    let graphic: Graphic

    var body: some View {
        Text(graphic.name)
    }
}

#Preview {
    GraphicsListView(canvases: canvases)
}

