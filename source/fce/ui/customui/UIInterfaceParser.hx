package fce.ui.customui;

import lime.utils.Assets;
import fce.ui.customui.UIInterfaceData;

class UIInterfaceParser
{
	public static function parseUIFile(file:String):UIInterfaceData
		return parseRawFile('assets/ui/interfaces/$file.txt');

	public static function parseRawFile(file:String):UIInterfaceData
		return parseRaw(Assets.getText(file).splitByLinebreak());

	public static function parseRaw(text:Array<String>):UIInterfaceData
	{
		var pieces:Array<UIInterfacePieceData> = [];

		for (line in text)
		{
			var split = line.split(' ');

			var box:UIInterfacePieceData = {
				type: split[0],
			};

			var xPos:Null<Int> = null;
			var yPos:Null<Int> = null;

			var widthPos:Null<Int> = null;
			var heightPos:Null<Int> = null;

			var alignmentPos:Null<Int> = null;

			switch (box.type)
			{
				case HFILL_BOX, VFILL_BOX:
					if (box.type == HFILL_BOX)
						heightPos = 1;
					else if (box.type == VFILL_BOX)
						widthPos = 1;

					xPos = 2;
					yPos = 3;

					alignmentPos = 4;

				case BOX:
					widthPos = 1;
					heightPos = 2;

					xPos = 3;
					yPos = 4;

					alignmentPos = 5;

				default:
					trace('Unknown UIInterfacePiece type: ${box.type}');
					box = null;
			}

			if (box == null)
				continue;

			if (widthPos != null)
				box.width = Std.parseFloat(split[widthPos]);

			if (heightPos != null)
				box.height = Std.parseFloat(split[heightPos]);

			if (xPos != null)
				box.x = Std.parseFloat(split[xPos]);

			if (yPos != null)
				box.y = Std.parseFloat(split[yPos]);

			if (alignmentPos != null)
				box.alignment = split[alignmentPos];

			trace('${box.type} piece : $box');
			pieces.push(box);
		}

		return {pieces: pieces};
	}
}
