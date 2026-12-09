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
		}

		return new UIInterfacePieceSprite(data);
	}
}
