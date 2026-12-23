package funkin.util.mobile;

#if (ios && cpp)
/**
 * Forces the iOS 15 native compatibility shim (`project/Build.xml` ->
 * `project/src/IOS15Compat.mm`) to be built and linked into the app binary.
 *
 * `ensure()` calls the native `MS15CompatKeepAlive` entry so the object member
 * that defines the missing iOS 16 UIKit symbol stays inside
 * libApplicationMain.a through the final static link.
 */
@:build(funkin.util.macro.LinkerMacro.xml('project/Build.xml'))
@:keep
class IOS15CompatShim
{
	@:native("MS15CompatKeepAlive")
	extern static function keepAlive():Void;

	public static function ensure():Void
	{
		keepAlive();
	}
}
#end
