package fce.ui.customui.pieces;

import flixel.util.FlxColor;
import fce.ui.customui.UIInterfaceData.UIIPieceAlignment;
import flixel.FlxG;
import fce.ui.customui.UIInterfaceData.UIInterfacePieceData;

class Box extends UIInterfacePieceSprite
{
	override function createAsset(data:UIInterfacePieceData)
	{
		if (data == null || data.width == null || data.height == null)
		{
			'Data Missing'.logOn(data == null);
			'Box Width Missing'.logOn(data.width == null);
			'Box Height Missing'.logOn(data.height == null);

			destroy();
			return;
		}

		makeGraphic(1, 1);

		setGraphicSize(data.width, data.height);
		updateHitbox();

		setPosition(0, 0);

		if ([null, UIIPieceAlignment.TOP, UIIPieceAlignment.CENTER].contains(data.alignment))
		{
			if (data.alignment == CENTER)
				screenCenter();

			applyPosition(data, 1);
		}
		else if (data.alignment == BOTTOM)
		{
			setPosition(0, FlxG.height - this.height);
			applyPosition(data, -1);
		}

        color = FlxColor.fromString(data.colour ?? '#ffffffff') ?? 0xFFFFFFFF;
	}
}
