package fce.ui.customui;

typedef UIInterfaceData =
{
	var pieces:Array<UIInterfacePieceData>;
}

typedef UIInterfacePieceData =
{
	var layer:Int;
	
	var type:UIIPieceType;
	
	var ?colour:String;

	var ?text:String;

	var ?width:Null<Float>;
	var ?height:Null<Float>;
	
	var ?x:Null<Float>;
	var ?y:Null<Float>;

	var ?size:Null<Int>;

	var ?alignment:UIIPieceAlignment;
}

enum abstract UIIPieceType(String) from String to String
{
	/** HFILL_BOX ^height ^x ^y ^alignment **/
	var HFILL_BOX = 'HFILL_BOX';

	/** VFILL_BOX ^width ^x ^y ^alignment **/
	var VFILL_BOX = 'VFILL_BOX';

	/** BOX ^width ^height ^x ^y ^alignment **/
	var BOX = 'BOX';

	/** TEXT ^size ^x ^y ^alignment ^text **/
	var TEXT = 'TEXT';
}

enum abstract UIIPieceAlignment(String) from String to String
{
	var TOP = 'TOP';
	var BOTTOM = 'BOTTOM';

	var CENTER = 'CENTER';

	var LEFT = 'LEFT';
	var RIGHT = 'RIGHT';
}
