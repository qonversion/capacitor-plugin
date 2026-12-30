import XCTest
@testable import QonversionPlugin

class QonversionPluginTests: XCTestCase {
    func testPluginIsBridgedUnderItsJSName() {
        let plugin = QonversionPlugin()

        XCTAssertEqual(plugin.identifier, "QonversionPlugin")
        XCTAssertEqual(plugin.jsName, "Qonversion")
        XCTAssertFalse(plugin.pluginMethods.isEmpty)
    }

    func testRemoteConfigMethodsRespondToCapacitorSelectors() throws {
        let plugin = QonversionPlugin()

        for name in ["remoteConfig", "remoteConfigList", "invalidateRemoteConfigsCache"] {
            let method = try XCTUnwrap(plugin.pluginMethods.first { $0.name == name })
            XCTAssertEqual(NSStringFromSelector(method.selector), name + ":")
            XCTAssertTrue(plugin.responds(to: method.selector), "Missing Capacitor handler for \(name)")
        }
    }

    func testNoCodesPluginIsBridgedUnderItsJSName() {
        let plugin = NoCodesPlugin()

        XCTAssertEqual(plugin.identifier, "NoCodesPlugin")
        XCTAssertEqual(plugin.jsName, "NoCodes")
        XCTAssertFalse(plugin.pluginMethods.isEmpty)
    }
}
