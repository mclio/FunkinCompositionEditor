package fce.util.tools;

class StringTools
{
	public static function splitByLinebreak(s:String)
		return [for (l in s.split('\n')) if (l != null && l.trim().length > 0) l.trim()];
}
