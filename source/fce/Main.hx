package fce;

import openfl.events.Event;
import flixel.FlxGame;

class Main extends FlxGame
{
	public function new()
	{
		super(0, 0, fce.editor.EditorState);
	}

	override function create(_:Event)
	{
		FCEAssets.getAllTexts();

		super.create(_);
	}
}
