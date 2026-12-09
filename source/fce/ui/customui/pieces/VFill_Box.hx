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

		data.height = FlxG.height;

		super.createAsset(data);
	}
}
