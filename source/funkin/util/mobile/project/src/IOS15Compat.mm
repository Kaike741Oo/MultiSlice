//
//  IOS15Compat.mm
//  MultiSlice
//
//  iOS 15 dyld compatibility shim.
//
//  UIWindowSceneSessionRoleExternalDisplayNonInteractive is only exported by
//  UIKit starting in iOS 16.0. SDL references that external constant
//  unconditionally: its @available(iOS 16.0, *) guard only controls runtime
//  execution, not the link-time symbol binding, so dyld aborts the launch on
//  iOS 15 with "Symbol not found: _UIWindowSceneSessionRoleExternalDisplayNonInteractive".
//
//  Defining the constant locally with its canonical NSString value resolves
//  that undefined reference at link time. SDL only consumes it through
//  -isEqualToString:, so the local value behaves identically to the UIKit one.

#import <Foundation/Foundation.h>

extern "C" {

NSString *const UIWindowSceneSessionRoleExternalDisplayNonInteractive
    = @"UIWindowSceneSessionRoleExternalDisplayNonInteractive";

}
