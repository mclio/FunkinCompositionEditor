package fce.ui.customui;

import flixel.group.FlxSpriteContainer;

class UIInterface extends FlxSpriteContainer
{
	public var _interface:String;

	public var _data:UIInterfaceData;

	public function new(_interface:String)
	{
		super();

		this._interface = _interface;
		this._data = UIInterfaceParser.parseUIFile(_interface);

		parse();
	}

	public function parse()
	{
		for (piece in _data.pieces) {}
	}
}
