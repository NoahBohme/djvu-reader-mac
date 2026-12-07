import AppKit
import UniformTypeIdentifiers

let djvuTypeID = "org.djvuzone.djvu"

@objc(DjVuDocument)
final class DjVuDocument: NSDocument {
    private var engine: DjVuEngine?

    override class var readableTypes: [String] { [djvuTypeID] }
    override class var writableTypes: [String] { [] }
    override class var autosavesInPlace: Bool { false }
    override class func isNativeType(_ type: String) -> Bool { false }

    override func read(from url: URL, ofType typeName: String) throws {
        engine = try DjVuEngine(path: url.path)
    }

    override func makeWindowControllers() {
        guard let engine else { return }
        addWindowController(ReaderWindowController(engine: engine, fileURL: fileURL))
    }
}

/// Makes sure .djvu / .djv files map to our document type even if the system resolves another UTI.
final class DocumentController: NSDocumentController {
    override func typeForContents(of url: URL) throws -> String {
        if ["djvu", "djv"].contains(url.pathExtension.lowercased()) { return djvuTypeID }
        return try super.typeForContents(of: url)
    }

    override func runModalOpenPanel(_ openPanel: NSOpenPanel, forTypes types: [String]?) -> Int {
        var allowed: [UTType] = [UTType(djvuTypeID)].compactMap { $0 }
        allowed += ["djvu", "djv"].compactMap { UTType(filenameExtension: $0) }
        openPanel.allowedContentTypes = allowed
        openPanel.allowsMultipleSelection = true
        return super.runModalOpenPanel(openPanel, forTypes: nil)
    }
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationWillFinishLaunching(_ notification: Notification) {
        _ = DocumentController()   // the first instance becomes NSDocumentController.shared
        NSApp.mainMenu = buildMainMenu()
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.activate(ignoringOtherApps: true)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            if NSDocumentController.shared.documents.isEmpty { NSDocumentController.shared.openDocument(nil) }
        }
    }

    func applicationShouldOpenUntitledFile(_ sender: NSApplication) -> Bool { false }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        if !flag { NSDocumentController.shared.openDocument(nil) }
        return false
    }

    private func buildMainMenu() -> NSMenu {
        let main = NSMenu()
        func submenu(_ title: String, _ items: [NSMenuItem]) -> NSMenu {
            let m = NSMenu(title: title)
            items.forEach(m.addItem)
            let host = NSMenuItem(title: title, action: nil, keyEquivalent: "")
            host.submenu = m
            main.addItem(host)
            return m
        }
        func item(_ t: String, _ a: String, _ k: String = "", _ mods: NSEvent.ModifierFlags = .command) -> NSMenuItem {
            let i = NSMenuItem(title: t, action: NSSelectorFromString(a), keyEquivalent: k)
            i.keyEquivalentModifierMask = mods
            return i
        }
        let sep = { NSMenuItem.separator() }

        _ = submenu("DjVu Reader", [
            item("About DjVu Reader", "orderFrontStandardAboutPanel:"), sep(),
            item("Hide DjVu Reader", "hide:", "h"),
            item("Hide Others", "hideOtherApplications:", "h", [.command, .option]),
            item("Show All", "unhideAllApplications:"), sep(),
            item("Quit DjVu Reader", "terminate:", "q"),
        ])

        let recent = NSMenuItem(title: "Open Recent", action: nil, keyEquivalent: "")
        let recentMenu = NSMenu(title: "Open Recent")
        recentMenu.perform(NSSelectorFromString("_setMenuName:"), with: "NSRecentDocumentsMenu")
        recentMenu.addItem(item("Clear Menu", "clearRecentDocuments:"))
        recent.submenu = recentMenu
        _ = submenu("File", [
            item("Open…", "openDocument:", "o"), recent, sep(),
            item("Close", "performClose:", "w"),
        ])

        _ = submenu("Edit", [
            item("Copy Page Text", "copyPageText:", "c", [.command, .shift]), sep(),
            item("Find…", "showFind:", "f"),
            item("Find Next", "findNext:", "g"),
            item("Find Previous", "findPrevious:", "g", [.command, .shift]),
        ])

        _ = submenu("View", [
            item("Zoom In", "zoomIn:", "="),
            item("Zoom Out", "zoomOut:", "-"),
            item("Actual Size", "actualSize:", "0"),
            item("Fit Width", "fitWidth:", "9"),
            item("Fit Page", "fitPage:", "8"), sep(),
            item("Enter Full Screen", "toggleFullScreen:", "f", [.command, .control]),
        ])

        _ = submenu("Go", [
            item("Previous Page", "previousPage:", String(Character(UnicodeScalar(NSUpArrowFunctionKey)!)), [.command]),
            item("Next Page", "nextPage:", String(Character(UnicodeScalar(NSDownArrowFunctionKey)!)), [.command]),
            item("First Page", "firstPage:", String(Character(UnicodeScalar(NSUpArrowFunctionKey)!)), [.command, .option]),
            item("Last Page", "lastPage:", String(Character(UnicodeScalar(NSDownArrowFunctionKey)!)), [.command, .option]), sep(),
            item("Go to Page…", "goToPagePrompt:", "g", [.command, .option]),
        ])

        let window = submenu("Window", [
            item("Minimize", "performMiniaturize:", "m"),
            item("Zoom", "performZoom:"), sep(),
            item("Bring All to Front", "arrangeInFront:"),
        ])
        NSApp.windowsMenu = window
        return main
    }
}
