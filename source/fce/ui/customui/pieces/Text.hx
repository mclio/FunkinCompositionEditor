package fce.ui.customui.pieces;

import flixel.util.FlxColor;
import fce.ui.customui.UIInterfaceData.UIInterfacePieceData;
import flixel.text.FlxText;

class Text extends UIInterfacePieceSprite
{
	public var textField:FlxText;

	public var text(get, set):String;

	function get_text():String
		return textField?.text ?? null;

	function set_text(text:String):String
		return (textField == null) ? null : textField.text = text;

	public var size(get, set):Int;

	function get_size():Int
		return textField?.size ?? 0;

	function set_size(size:Int):Int
		return (textField == null) ? 0 : textField.size = size;

	function get_x():Float
		return textField?.x ?? 0;

	override function set_x(x:Float):Float
		return (textField == null) ? 0 : textField.x = x;

	function get_y():Float
		return textField?.y ?? 0;

	override function set_y(y:Float):Float
		return (textField == null) ? 0 : textField.y = y;

	override function createAsset(data:UIInterfacePieceData)
	{
		if (data == null || data.size == null || data.text == null)
		{
			'Data Missing'.logOn(data == null);
			'Text Size Missing'.logOn(data.size == null);
			'Text... Text Missing'.logOn(data.text == null);

			destroy();
			return;
		}

        textField = new FlxText(1000, 0, 0, data.text, data.size);
        textField.color = FlxColor.fromString(data.colour ?? '#ffffffff') ?? 0xFFFFFFFF;

		if (data.alignment != null)
		{
			switch (data.alignment)
			{
				case BOTTOM:
				case CENTER:
				case LEFT:
				case RIGHT:
				case TOP:
			}
		}
		else
			applyPosition(data, -1);

        trace(this);
	}

	override function draw()
	{
		if (visible && textField != null && textField.camera != null)
		{
			textField.camera = camera;
			textField.draw();
		}
	}
}
