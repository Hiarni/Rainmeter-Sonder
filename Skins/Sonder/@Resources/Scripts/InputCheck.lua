-- Zahleneingaben der Einstellungen: Komma als Dezimaltrenner erlauben, alles andere verwerfen (alter Wert bleibt)
function WriteNumber(name, text, min)
	local n = tonumber((text:gsub(',', '.')))
	if n and n >= min and n < 1000 then
		SKIN:Bang('!WriteKeyValue', 'Variables', name, n, '#@#Variables.inc')
	end
end
