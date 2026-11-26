package options;

import objects.Alphabet;

class MiscSettingsSubState extends BaseOptionsMenu
{
	public function new()
	{
		var option:Option = new Option('Color Filter:',
			"What Color Filter should be used?",
			'colorFilter',
			STRING,
			['None', 'No Red', 'No Green', 'No Blue', 'B&W', 'Ultra']);

		addOption(option);
		option.onChange = onChangeColorFilter;

		super();
	}

	function onChangeColorFilter()
	{
		Main.applyColorFilter();
	}
}