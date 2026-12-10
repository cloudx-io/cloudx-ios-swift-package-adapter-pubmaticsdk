@import CloudXPubMaticSDKAdapter;
@import CloudXPubMaticSDKAdapterPackage;
@import XCTest;

@interface CloudXPubMaticSDKAdapterObjCTests : XCTestCase
@end

@implementation CloudXPubMaticSDKAdapterObjCTests

- (void)testAdapterIsLinkedAndRegistered {
    XCTAssertEqualObjects(CloudXPubMaticSDKAdapterVersion, @"5.5.0.0");
    XCTAssertNotNil(NSClassFromString(@"CLXPubMaticSDKInitializer"));
}

@end
