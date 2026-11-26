package debug;

import flixel.FlxG;
import openfl.text.TextField;
import openfl.text.TextFormat;
import flixel.util.FlxStringUtil;
import backend.ClientPrefs;

/**
	The FPS class provides an easy-to-use monitor to display
	the current frame rate of an OpenFL project
**/
class FPSCounter extends TextField
{
	public var currentFPS(default, null):Int;

	public var memoryMegas(get, never):Float;

	@:noCompletion private var times:Array<Float>;

	public function new(x:Float = 10, y:Float = 10, color:Int = 0x00FF00)
	{
		super();

		this.x = x;
		this.y = y;

		currentFPS = 0;
		selectable = false;
		mouseEnabled = false;
		defaultTextFormat = new TextFormat("_sans", 14, color);
		autoSize = LEFT;
		multiline = true;
		text = "FPS: ";

		times = [];
	}

	var deltaTimeout:Float = 0.0;

	private override function __enterFrame(deltaTime:Float):Void
	{
		final now:Float = haxe.Timer.stamp() * 1000;
		times.push(now);

		while (times.length > 0 && times[0] < now - 1000)
			times.shift();

		if (deltaTimeout < 50)
		{
			deltaTimeout += deltaTime;
			return;
		}

		if (!ClientPrefs.data.useFakeFramerate) {
			currentFPS = times.length < FlxG.updateFramerate ? times.length : FlxG.updateFramerate;
		} else {
			currentFPS = ClientPrefs.data.fakeFramerate;
		}

		updateText();
		deltaTimeout = 0.0;
	}

	public dynamic function updateText():Void
	{
		var label:String = "FPS";
		var engineTag:String = "Psych Engine";

		if (ClientPrefs.data.fpsTextStyle == "Green Engine")
		{
			label = "Frames Per Second";
			engineTag = "Green Engine";
		}

		var finalText:String = label + ": " + currentFPS
			+ "\nMemory: " + FlxStringUtil.formatBytes(memoryMegas);

		if (ClientPrefs.data.showEngineLabel)
		{
			finalText += "\n" + engineTag;
		}
		else
		{
			finalText += "\n";
		}

		text = finalText;

		textColor = 0xFF00FF00;

		if (currentFPS < FlxG.drawFramerate * 0.5)
			textColor = 0xFFFF0000;
	}

	inline function get_memoryMegas():Float
		return cpp.vm.Gc.memInfo64(cpp.vm.Gc.MEM_INFO_USAGE);
}