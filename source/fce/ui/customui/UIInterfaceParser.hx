package fce.ui.customui;

import flixel.util.FlxSort;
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

		for (i => line in text)
		{
			var split = line.split(' ');

			var box:UIInterfacePieceData = {
				layer: i,
				type: split[0],
			};

			var pos = {
				x: null,
				y: null,
				width: null,
				height: null,
				alignment: null,
				colour: null,
				size: null,
				text: null,
			};

			switch (box.type)
			{
				case HFILL_BOX, VFILL_BOX:
					if (box.type == VFILL_BOX) pos.width = 1;
					else if (box.type == HFILL_BOX) pos.height = 1;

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

				case TEXT:
					pos.size = 1;
					pos.x = 2;
					pos.y = 3;
					pos.alignment = 4;
					pos.text = 5;

				default:
					trace('Unknown UIInterfacePiece type: ${box.type}');
					box = null;
			}

			if (box == null) continue;

			function applyField(field:String)
			{
				final i = Reflect.field(pos, field);
				if (i != null) Reflect.setField(box, field, split[i]);
			}

			function applyIntField(field:String)
			{
				final i = Reflect.field(pos, field);
				if (i != null) Reflect.setField(box, field, Std.parseInt(split[i]));
			}

			function applyFloatField(field:String)
			{
				final i = Reflect.field(pos, field);
				if (i != null) Reflect.setField(box, field, Std.parseFloat(split[i]));
			}

			function applyTextField(field:String)
			{
				final i = Reflect.field(pos, field);
				if (i != null) Reflect.setField(box, field, [for (index => content in split) if (index >= i) content].join(' '));
			}

			applyFloatField('width');
			applyFloatField('height');

			applyFloatField('x');
			applyFloatField('y');

			applyField('alignment');

			applyField('colour');

			applyIntField('size');

			applyTextField('text');

			trace('${box.type} piece : $box');
			pieces.push(box);
		}

		pieces.sort((a, b) -> FlxSort.byValues(FlxSort.ASCENDING, a.layer, b.layer));

		return {pieces: pieces};
	}
}
