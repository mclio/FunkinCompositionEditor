package fce.ui.customui;

import flixel.FlxSprite;
import fce.ui.customui.pieces.*;
import fce.ui.customui.UIInterfaceData;

class UIInterfacePieceSprite extends FlxSprite
{
	override public function new(data:UIInterfacePieceData)
	{
		super();

		createAsset(data);
	}

	public function createAsset(data:UIInterfacePieceData)
	{
		destroy();
	}

	public static function create(data:UIInterfacePieceData):UIInterfacePieceSprite
	{
		switch (data.type)
		{
			case BOX:
				return new Box(data);
			case HFILL_BOX:
				return new HFill_Box(data);
			case VFILL_BOX:
				return new VFill_Box(data);
			case TEXT:
				return new Text(data);
		}

		return new UIInterfacePieceSprite(data);
	}

	public function applyPosition(data:UIInterfacePieceData, multiplier:Float = 1)
	{
		if (data.x != null) this.x += data.x * multiplier;

		if (data.y != null) this.y += data.y * multiplier;
	}
}
