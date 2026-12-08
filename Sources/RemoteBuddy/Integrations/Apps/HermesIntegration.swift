import Foundation

enum HermesIntegration {
    static let definition = AppIntegrationDefinition(
        integration: .hermes,
        presetApplication: .hermes,
        bundleIdentifier: "com.nousresearch.hermes",
        title: "Hermes",
        detailKey: "application_integration.hermes.detail",
        focusStrategy: .accessibilityComposer,
        focus: ComposerFocusProfile(
            // Hermes desktop (Electron) exposes its conversation input as an AXTextArea
            // with AXDescription/AXPlaceholderValue "Message Hermes", "Message", or "消息".
            verifiedTextAreaLabels: ["消息", "message", "message hermes"],
            verifiedOnly: true
        )
    )
}
