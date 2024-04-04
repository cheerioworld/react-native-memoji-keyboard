#import <Foundation/Foundation.h>
#import <React/RCTViewManager.h>
#import <React/RCTEventEmitter.h>

#import "NevermetNativeKeyboard-Bridging-Header.h"

@interface RCT_EXTERN_MODULE(NevermetNativeKeyboardViewManager, RCTViewManager)
RCT_EXPORT_VIEW_PROPERTY(onPressed, RCTBubblingEventBlock)
@end
