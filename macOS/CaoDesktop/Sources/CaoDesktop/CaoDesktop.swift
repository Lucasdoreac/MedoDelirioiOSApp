import SwiftUI

@main
struct CaoDesktopApp: App {
    @StateObject private var state = WorkState()

    var body: some Scene {
        WindowGroup("CAO") {
            WorkspaceView(state: state)
                .frame(minWidth: 720, minHeight: 480)
                .preferredColorScheme(.dark)
        }
    }
}

struct WorkspaceView: View {
    @ObservedObject var state: WorkState
    private let amber = Color(red: 0.95, green: 0.69, blue: 0.34)
    private let background = Color(red: 0.10, green: 0.105, blue: 0.11)

    var body: some View {
        NavigationSplitView {
            VStack(alignment: .leading, spacing: 20) {
                HStack(spacing: 10) {
                    Text("C")
                        .font(.title2.bold())
                        .foregroundStyle(amber)
                        .frame(width: 40, height: 40)
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(amber.opacity(0.65)))
                    VStack(alignment: .leading) {
                        Text("CAO").font(.headline).tracking(3)
                        Text("ESPAÇO DE TRABALHO").font(.caption2).foregroundStyle(.secondary)
                    }
                }
                .padding(.horizontal, 12)
                .padding(.top, 20)

                List(Section.allCases, selection: $state.selection) { section in
                    Label(section.rawValue, systemImage: icon(for: section))
                        .tag(section)
                }
                .listStyle(.sidebar)
                Spacer()
                Text("DEMONSTRAÇÃO LOCAL")
                    .font(.caption2.bold()).tracking(1)
                    .foregroundStyle(.secondary)
                    .padding(16)
            }
            .navigationSplitViewColumnWidth(min: 190, ideal: 220)
        } detail: {
            ZStack(alignment: .topLeading) {
                background.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        HStack {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("CAO / DEMONSTRAÇÃO")
                                    .font(.caption.bold()).tracking(1.5).foregroundStyle(amber)
                                Text(state.selection.rawValue).font(.largeTitle.bold())
                            }
                            Spacer()
                            Button("Reiniciar exemplo") { state.reset() }
                                .accessibilityHint("Retorna ao início e apaga o estado de demonstração")
                        }
                        Divider()
                        switch state.selection {
                        case .conversation: conversation
                        case .queue: queue
                        case .receipt: receipt
                        }
                        Spacer(minLength: 30)
                        Text("Dados fictícios · Sem conexão com o SOBER")
                            .font(.caption).foregroundStyle(.secondary)
                    }
                    .padding(36)
                    .frame(maxWidth: 820, alignment: .leading)
                }
            }
        }
        .tint(amber)
    }

    private func icon(for section: Section) -> String {
        switch section {
        case .conversation: return "bubble.left.and.bubble.right"
        case .queue: return "tray.full"
        case .receipt: return "doc.text"
        }
    }

    private var conversation: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Uma conversa, um próximo passo.").font(.title2.bold())
            card {
                Text("VOCÊ · EXEMPLO").font(.caption.bold()).foregroundStyle(amber)
                Text("CAO, prepare um resumo da minha agenda de hoje.")
            }
            card {
                Text("CAO · EXEMPLO").font(.caption.bold()).foregroundStyle(amber)
                Text("Este pedido é fictício. Recebê-lo cria uma atividade de demonstração na fila; isso não significa que o trabalho foi concluído.")
                Button("Receber pedido de exemplo") { state.receiveExample() }
                    .buttonStyle(.borderedProminent)
            }
        }
    }

    private var queue: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Acompanhe o que chegou.").font(.title2.bold())
            if state.received {
                card {
                    Text("RECEBIDO · DEMONSTRAÇÃO").font(.caption.bold()).foregroundStyle(amber)
                    Text("Resumo da agenda").font(.headline)
                    Text("Pedido recebido; execução e resultado ainda não existem.")
                        .foregroundStyle(.secondary)
                    Button("Abrir recibo") { state.showReceipt() }
                        .buttonStyle(.borderedProminent)
                }
            } else {
                Text("Nenhum pedido de exemplo recebido.").foregroundStyle(.secondary)
                Button("Ir para conversa") { state.selection = .conversation }
            }
        }
    }

    private var receipt: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Recibo do pedido").font(.title2.bold())
            if state.receiptOpen && state.received {
                card {
                    Text("DEMO-001").font(.caption.bold()).foregroundStyle(amber)
                    Text("Resumo da agenda").font(.headline)
                    LabeledContent("Estado", value: "Recebido")
                    LabeledContent("Origem", value: "Conversa de demonstração")
                    LabeledContent("Resultado", value: "Ainda não produzido")
                    Text("Este recibo é local e fictício; não confirma execução nem entrega.")
                        .font(.callout).foregroundStyle(.secondary)
                }
                Button("Voltar à fila") { state.selection = .queue }
            } else {
                Text("Receba um pedido e abra seu recibo pela fila.").foregroundStyle(.secondary)
                Button("Ir para conversa") { state.selection = .conversation }
            }
        }
    }

    private func card<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12, content: content)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(20)
            .background(Color.white.opacity(0.045), in: RoundedRectangle(cornerRadius: 12))
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.white.opacity(0.1)))
    }
}
