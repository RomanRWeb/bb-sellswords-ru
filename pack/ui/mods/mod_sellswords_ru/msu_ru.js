// Sellswords Updated: значения enum-настроек MSU приходят в JS как есть
// (Rosetta переводит только заголовок настройки и тултип, но не кнопки enum).
// Файлы MSU не подменяются: методы EnumSetting/ModSettingsScreen оборачиваются,
// текст кнопки меняется после отрисовки; при изменении MSU скрипт просто ничего не трогает.
(function ()
{
	var VALORES = {
		// SellswordsSpawn
		'Enabled': 'Включено',
		'Enabled until destroyed': 'Включено до уничтожения',
		'Disabled': 'Отключено',
		// SellswordsPerk (список навыков Legends)
		'Back to Basics': 'Возвращение к основам',
		'Backstabber': 'Спинорез',
		'Berserker': 'Берсерк',
		'Dodge': 'Уклонение',
		'Fortified Mind': 'Укреплённый разум',
		'Freedom of Movement': 'Свобода движений',
		'Mind Over Body': 'Власть духа над телом',
		'Near Death Experience': 'Опыт близкой смерти',
		'Nine Lives': 'Девять жизней',
		'Pathfinder': 'Следопыт',
		'Quick Hands': 'Ловкость рук',
		'Steel Brow': 'Стальной лоб',
		'Student': 'Ученик',
		'Tactical Maneuvers': 'Тактические манёвры',
		'Underdog': 'Неудачник'
	};

	var propio = function (_obj, _clave) { return Object.prototype.hasOwnProperty.call(_obj, _clave); };

	// Переводим кнопку enum, только если ВСЕ значения списка есть в словаре
	// (иначе оставляем английский, чтобы не получить смесь языков).
	var traduceBoton = function (_ajuste)
	{
		try
		{
			if (!_ajuste || !_ajuste.button || !_ajuste.data || typeof _ajuste.data.value !== 'string') return;
			var valor = _ajuste.data.value;
			if (!propio(VALORES, valor)) return;
			var valores = _ajuste.data.array;
			if (valores && valores.length)
			{
				for (var i = 0; i < valores.length; i++)
					if (typeof valores[i] === 'string' && !propio(VALORES, valores[i])) return;
			}
			_ajuste.button.changeButtonText(VALORES[valor]);
		}
		catch (e) {}
	};

	var envuelve = function (_proto, _nombre, _despues)
	{
		if (typeof _proto[_nombre] !== 'function' || _proto[_nombre].__ssuRu === true) return;
		var original = _proto[_nombre];
		var envuelta = function ()
		{
			var ret = original.apply(this, arguments);
			try { _despues.call(this, arguments); } catch (e) {}
			return ret;
		};
		envuelta.__ssuRu = true;
		_proto[_nombre] = envuelta;
	};

	var instalar = function ()
	{
		if (typeof EnumSetting !== 'undefined')
		{
			var pe = EnumSetting.prototype;
			if (pe.__ssuRuEnum !== true)
			{
				pe.__ssuRuEnum = true;
				envuelve(pe, 'cycle', function () { traduceBoton(this); });
				envuelve(pe, 'updateValue', function () { traduceBoton(this); });
			}
		}
		if (typeof ModSettingsScreen !== 'undefined')
		{
			var pm = ModSettingsScreen.prototype;
			if (pm.__ssuRuPage !== true)
			{
				pm.__ssuRuPage = true;
				envuelve(pm, 'switchToPage', function ()
				{
					this.mActiveSettings.forEach(function (_ajuste)
					{
						if (typeof EnumSetting !== 'undefined' && _ajuste instanceof EnumSetting) traduceBoton(_ajuste);
					});
				});
			}
		}
	};

	instalar();
	setTimeout(instalar, 200);
	setTimeout(instalar, 1000);
	setTimeout(instalar, 2500);
})();
