package fce.ui.customui;

typedef UIInterfaceData =
{
	var pieces:Array<UIInterfacePieceData>;
}

typedef UIInterfacePieceData =
{
	var type:UIIPieceType;
	
	var ?colour:String;

	var ?width:Float;
	var ?height:Float;
	
	var ?x:Float;
	var ?y:Float;

	var ?alignment:UIIPieceAlignment;
}

enum abstract UIIPieceType(String) from String to String
{
	/** HFILL_BOX ^height ^x ^y ^alignment **/
	var HFILL_BOX = 'HFILL_BOX';

	/** VFILL_BOX *width *x *y *alignment **/
	var VFILL_BOX = 'VFILL_BOX';

	/** BOX *width *height *x *y *alignment **/
	var BOX = 'BOX';
}

enum abstract UIIPieceAlignment(String) from String to String
{
	var TOP = 'TOP';
	var CENTER = 'CENTER';
	var BOTTOM = 'BOTTOM';
}
