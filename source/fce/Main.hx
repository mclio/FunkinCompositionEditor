package fce;

import flixel.FlxGame;

class Main extends FlxGame
{
	public function new()
	{
		super(0, 0, fce.editor.EditorState);
	}
}
