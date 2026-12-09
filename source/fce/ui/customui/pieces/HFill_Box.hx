package fce.ui.customui.pieces;

import flixel.FlxG;
import fce.ui.customui.UIInterfaceData.UIInterfacePieceData;

class HFill_Box extends Box
{
	override function createAsset(data:UIInterfacePieceData)
	{
		if (data == null || data.height == null)
		{
			'Data Missing'.logOn(data == null);
			'HFill Box Height Missing'.logOn(data.height == null);

			destroy();
			return;
		}

		if (data.x != null && data.x < 0)
			data.x = 0;

		data.width = FlxG.width - (data.x ?? 0);

		super.createAsset(data);
	}
}
