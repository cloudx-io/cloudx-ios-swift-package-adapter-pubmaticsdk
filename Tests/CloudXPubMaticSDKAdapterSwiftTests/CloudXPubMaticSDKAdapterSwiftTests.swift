import CloudXPubMaticSDKAdapter
import CloudXPubMaticSDKAdapterPackage
import XCTest

final class CloudXPubMaticSDKAdapterSwiftTests: XCTestCase {
    func testAdapterIsLinkedAndRegistered() {
        XCTAssertEqual(CloudXPubMaticSDKAdapterVersion, "5.5.0.0")
        XCTAssertNotNil(NSClassFromString("CLXPubMaticSDKInitializer"))
    }
}
