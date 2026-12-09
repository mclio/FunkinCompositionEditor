package fce;

import haxe.io.Path;
import sys.FileSystem;
import lime.utils.Assets;

using StringTools;

typedef RawReadDirectoryFilter = String->Bool;

enum abstract ReadDirectoryFilter(RawReadDirectoryFilter) from RawReadDirectoryFilter to RawReadDirectoryFilter
{
	public static final TEXT_FILE = new ReadDirectoryFilter(p -> return new Path(p).ext == 'txt');

	public function new(filter:RawReadDirectoryFilter)
		this = filter;

    public function apply(provide:String):Bool
        return this(provide);
}

class FCEAssets
{
	public static var texts:Map<String, String> = [];

	public static function getAllTexts()
	{
		texts.clear();

		var textFiles = readDirectory('assets', true, ReadDirectoryFilter.TEXT_FILE);

		for (file in textFiles)
			texts.set(file, Assets.getText(file));

		trace('Grabbed ${textFiles.length} text(s)');
	}

	public static function readDirectory(directory:String = 'assets', recursive:Bool = false, ?filter:ReadDirectoryFilter):Array<String>
	{
		if (directory == null)
			return [];

		directory = new Path(directory).dir;

		#if sys
		if (!recursive)
			return FileSystem.readDirectory(directory) ?? [];

		var files = [];

		for (file in FileSystem.readDirectory(directory) ?? [])
		{
			var path = '$directory/$file';

			if (FileSystem.isDirectory(path))
				for (subpath in readDirectory(directory, recursive, filter))
					files.push(subpath);
			else if (filter != null && filter.apply(path))
				files.push(path);
		}

		return files;
		#else
		return Assets.list().filter(p -> return (recursive) ? p.startsWith(directory) : new Path(p).dir == directory);
		#end
	}
}
