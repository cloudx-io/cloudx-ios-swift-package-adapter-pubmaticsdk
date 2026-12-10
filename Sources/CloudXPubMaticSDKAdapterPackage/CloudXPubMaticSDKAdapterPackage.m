#import <CloudXPubMaticSDKAdapter/CloudXPubMaticSDKAdapter.h>

@interface CloudXPubMaticSDKAdapterPackageLoader : NSObject
@end

@implementation CloudXPubMaticSDKAdapterPackageLoader

+ (void)load {
    CloudXPubMaticSDKAdapterRegister();
}

@end
