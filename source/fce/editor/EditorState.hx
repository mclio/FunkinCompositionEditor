package fce.editor;

import flixel.FlxState;
import fce.ui.customui.UIInterface;

class EditorState extends FlxState
{
	var primary_editor:UIInterface;

	override public function create()
	{
		super.create();

		add(primary_editor = new UIInterface('primary_editor'));
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
	}
}
