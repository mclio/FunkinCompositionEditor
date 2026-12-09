package fce.ui.customui;

import flixel.group.FlxSpriteContainer;

class UIInterface extends FlxSpriteContainer
{
	public var id:String;

	public var data:UIInterfaceData;

	public function new(id:String)
	{
		super();

		this.id = id;
		this.data = UIInterfaceParser.parseUIFile(id);

		parse();
	}

	public function parse()
	{
		for (piece in data.pieces)
		{
			var sprite = UIInterfacePieceSprite.create(piece);

			if (sprite != null && sprite.exists)
			{
				add(sprite);
			}
		}
	}
}
