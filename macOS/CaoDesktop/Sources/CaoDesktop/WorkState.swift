import Foundation

enum Section: String, CaseIterable, Identifiable {
    case conversation = "Conversa"
    case queue = "Fila"
    case receipt = "Recibo"
    var id: Self { self }
}

/// Estado em memória para demonstração; não representa um trabalho real.
final class WorkState: ObservableObject {
    @Published var selection: Section = .conversation
    @Published private(set) var received = false
    @Published private(set) var receiptOpen = false

    func receiveExample() {
        received = true
        receiptOpen = false
        selection = .queue
    }

    func showReceipt() {
        guard received else { return }
        receiptOpen = true
        selection = .receipt
    }

    func reset() {
        received = false
        receiptOpen = false
        selection = .conversation
    }
}
