function Scale(n)
  -- Inline-Schriftgrößen mit SettingsFontSize (70–110 %) mitwachsen lassen
  return math.floor(tonumber(n) * tonumber(SKIN:GetVariable("SettingsFontSize", "100")) / 100 + 0.5)
end
