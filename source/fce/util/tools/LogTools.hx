package fce.util.tools;

import haxe.PosInfos;

class LogTools
{
	public static function logOn(log:String, condition:Bool, ?infos:PosInfos)
	{
		if (condition)
			haxe.Log.trace(log, infos);
	}
}
