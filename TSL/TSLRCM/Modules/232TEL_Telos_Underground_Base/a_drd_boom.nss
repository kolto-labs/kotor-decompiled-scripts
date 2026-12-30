void main() {
	effect efDamage = EffectDamage(1000, 2048, 6);
	object oG_drd_inact = GetObjectByTag("g_drd_inact", 0);
	object oTarget = GetObjectByTag("g_drd_inact", 1);
	object oTarget2 = GetObjectByTag("g_drd_inact", 2);
	object oTarget3 = GetObjectByTag("g_drd_inact", 3);
	object oTarget4 = GetObjectByTag("g_drd_inact", 4);
	DelayCommand(1.0, ApplyEffectToObject(0, efDamage, oG_drd_inact, 0.0));
	DelayCommand(1.0, ApplyEffectToObject(0, efDamage, oTarget, 0.0));
	DelayCommand(1.0, ApplyEffectToObject(0, efDamage, oTarget2, 0.0));
	DelayCommand(1.0, ApplyEffectToObject(0, efDamage, oTarget3, 0.0));
	DelayCommand(1.0, ApplyEffectToObject(0, efDamage, oTarget4, 0.0));
}
