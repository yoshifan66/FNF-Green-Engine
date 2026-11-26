package backend;

import backend.ClientPrefs;
import flixel.FlxG;

class Rating
{
	public var name:String = '';
	public var image:String = '';
	public var hitWindow:Null<Float> = 0.0; // ms
	public var ratingMod:Float = 1;
	public var score:Int = 350;
	public var noteSplash:Bool = true;
	public var hits:Int = 0;

	public function new(name:String)
	{
		this.name = name;
		this.image = name;
		this.hitWindow = 0;

		var window:String = name + 'Window';

		try
		{
			this.hitWindow = Reflect.field(ClientPrefs.data, window);
		}
		catch(e)
		{
			FlxG.log.error(e);
		}
	}

	public static function loadDefault():Array<Rating>
	{
		// Die Variable muss außerhalb des if/else existieren,
		// damit sie auch danach noch zurückgegeben werden kann.
		var ratingsData:Array<Rating> = [];

		if (!ClientPrefs.getGameplaySetting('botplay'))
		{
			// Highest rating goes first
			var rating:Rating = new Rating('sick');
			ratingsData.push(rating);

			rating = new Rating('good');
			rating.ratingMod = 0.67;
			rating.score = 200;
			rating.noteSplash = false;
			ratingsData.push(rating);

			rating = new Rating('bad');
			rating.ratingMod = 0.34;
			rating.score = 100;
			rating.noteSplash = false;
			ratingsData.push(rating);

			rating = new Rating('shit');
			rating.ratingMod = 0;
			rating.score = 50;
			rating.noteSplash = false;
			ratingsData.push(rating);
		}
		else
		{
			var rating:Rating = new Rating('none');
			rating.score = 0;
			rating.noteSplash = true;
			ratingsData.push(rating);
		}

		return ratingsData;
	}
}