package funkin.util.mobile;

#if (ios && cpp)
/**
 * Forces the iOS 15 native compatibility shim (`project/Build.xml` ->
 * `project/src/IOS15Compat.mm`) to be built and linked into the app binary.
 *
 * The class itself has no logic; its only job is to carry the `@:build`
 * metadata that registers the native Build.xml with hxcpp.
 */
@:build(funkin.util.macro.LinkerMacro.xml('project/Build.xml'))
@:keep
class IOS15CompatShim
{
	/** No-op. Never call this directly; it exists so the shim stays linked. */
	public static function ensure():Void {}
}
#end
