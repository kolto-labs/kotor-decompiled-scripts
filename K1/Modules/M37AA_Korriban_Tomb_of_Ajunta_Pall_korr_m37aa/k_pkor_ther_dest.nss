void main() {

	effect eVFX = EffectVisualEffect(VFX_FNF_GRENADE_PLASMA);
	object oPC = GetFirstPC();
	effect eDeath = EffectDeath();
	object oTherObel = GetObjectByTag("kor37_therangen", 0);
	location lTherObel = GetLocation(oTherObel);
	object oPad1 = GetItemPossessedBy(oPC, "kor37_datapad01");
	object oPad2 = GetItemPossessedBy(oPC, "kor37_datapad02");

	ActionPauseConversation();

	if (GetIsObjectValid(oPad1))
		{
			DestroyObject(oPad1);
		}
	if (GetIsObjectValid(oPad2))
		{
			DestroyObject(oPad2);
		}

	ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eVFX, lTherObel, 0.0);
	ApplyEffectToObject(DURATION_TYPE_INSTANT, eDeath, oTherObel, 0.0);

	PlayRumblePattern(13);

	ActionWait(2.0);
	ActionResumeConversation();
}
