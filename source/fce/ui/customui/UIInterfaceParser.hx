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

			var pos = {
				x: null,
				y: null,
				width: null,
				height: null,
				alignment: null,
				colour: null,
			};

			switch (box.type)
			{
				case HFILL_BOX, VFILL_BOX:
					if (box.type == VFILL_BOX)
						pos.width = 1;
					else if (box.type == HFILL_BOX)
						pos.height = 1;

					pos.x = 2;
					pos.y = 3;

					pos.alignment = 4;

					pos.colour = 5;

				case BOX:
					pos.width = 1;
					pos.height = 2;

					pos.x = 3;
					pos.y = 4;

					pos.alignment = 5;

					pos.colour = 6;

				default:
					trace('Unknown UIInterfacePiece type: ${box.type}');
					box = null;
			}

			if (box == null)
				continue;

			if (pos.width != null)
				box.width = Std.parseFloat(split[pos.width]);
			if (pos.height != null)
				box.height = Std.parseFloat(split[pos.height]);
			if (pos.x != null)
				box.x = Std.parseFloat(split[pos.x]);
			if (pos.y != null)
				box.y = Std.parseFloat(split[pos.y]);
			if (pos.alignment != null)
				box.alignment = split[pos.alignment];
			if (pos.colour != null)
				box.colour = split[pos.colour];

			trace('${box.type} piece : $box');
			pieces.push(box);
		}

		return {pieces: pieces};
	}
}
