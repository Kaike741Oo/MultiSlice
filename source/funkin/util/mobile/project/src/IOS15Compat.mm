//
//  IOS15Compat.mm
//  MultiSlice
//
//  iOS 15 dyld compatibility shim.
//
//  UIWindowSceneSessionRoleExternalDisplayNonInteractive is an NSString global
//  exported by UIKit only since iOS 16.0. SDL references that external symbol
//  unconditionally (its @available guard only controls runtime execution, not
//  link-time binding), so on iOS 15 dyld aborts the launch with
//  "Symbol not found: _UIWindowSceneSessionRoleExternalDisplayNonInteractive".
//
//  We provide the same symbol name inside the app binary. It is plain mutable
//  C data (no ObjC/ARC folding), marked used + no_dead_strip so neither the
//  compiler nor -dead_strip can drop it. SDL only feeds it to
//  -isEqualToString:, where a nil value simply yields NO; external-display
//  accessories are not expected on the iPhone 7 Plus / iOS 15 target anyway.
//

extern "C" {

__attribute__((visibility("default")))
__attribute__((used))
__attribute__((no_dead_strip))
void *UIWindowSceneSessionRoleExternalDisplayNonInteractive = 0;

// Referenced from Haxe (IOS15CompatShim.ensure) to keep this object member
// pulled into libApplicationMain.a even when nothing else references the data.
__attribute__((visibility("default")))
__attribute__((used))
__attribute__((no_dead_strip))
void MS15CompatKeepAlive(void)
{
    asm volatile("");
}

}
