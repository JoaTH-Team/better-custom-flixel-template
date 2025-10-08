package;

import flixel.FlxG;
import cataclysm.Cataclysm;
import flixel.FlxGame;
import openfl.display.Sprite;

class Main extends Sprite
{
	public function new()
	{
		super();
		addChild(new FlxGame(0, 0, PlayState));

		#if USING_CRASH_HANDLER
		setupCrashHandler();
		#end
	}

	#if USING_CRASH_HANDLER
	function setupCrashHandler()
	{
		var crash_handler:Cataclysm = new Cataclysm();
		crash_handler.setup("crashlogs", FlxG.stage.application.meta.get('file'));
		crash_handler.onApplicationCrash = function()
		{
			trace("The App Has Crashed. Check The Logs Folder For More Info...");
		};
	}
	#end
}
