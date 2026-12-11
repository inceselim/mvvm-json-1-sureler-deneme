import Foundation

final class SureListViewModel: ObservableObject {
    @Published private(set) var sureler: [Sure] = []
    @Published private(set) var errorMessage: String?

    init() {
        loadSures()
    }

    func loadSures() {
        do {
            sureler = try BundleJSONLoader.load("surelerData.json", as: [Sure].self)
            errorMessage = nil
        } catch {
            sureler = []
            errorMessage = "Sureler yüklenemedi: \(error.localizedDescription)"
        }
    }
}
