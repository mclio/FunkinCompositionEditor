package fce.ui.customui.pieces;

import flixel.FlxG;
import fce.ui.customui.UIInterfaceData.UIInterfacePieceData;

class VFill_Box extends Box
{
	override function createAsset(data:UIInterfacePieceData)
	{
		if (data == null || data.width == null)
		{
			'Data Missing'.logOn(data == null);
			'VFill Box Height Missing'.logOn(data.height == null);

			destroy();
			return;
		}

		if (data.y != null && data.y < 0)
			data.y = 0;

		data.height = FlxG.height - (data.y ?? 0);

		super.createAsset(data);
	}
}
