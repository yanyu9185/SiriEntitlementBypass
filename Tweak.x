#import <Intents/Intents.h>

// 私有方法兜底：不同 iOS 版本可能变动，即使不存在也不影响主 hook
@interface INPreferences (SiriBypassPrivate)
- (void)assertThisProcessHasSiriEntitlement;
@end

%hook INPreferences

// 主 hook：公开类方法，崩溃调用链必然经过这里
+ (INSiriAuthorizationStatus)siriAuthorizationStatus {
    return INSiriAuthorizationStatusAuthorized;
}

+ (void)requestSiriAuthorization:(void (^)(INSiriAuthorizationStatus status))completion {
    if (completion) {
        completion(INSiriAuthorizationStatusAuthorized);
    }
}

// 兜底：原实现会检查 entitlement 并抛 NSInternalInconsistencyException
- (void)assertThisProcessHasSiriEntitlement {
    return;
}

%end
