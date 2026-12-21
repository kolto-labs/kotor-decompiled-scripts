void DestroyAirlockConsole();

void DestroyAirlockConsole() {
	AurPostString("k_desairlock: Console was hit", 5, 15, 10.0);
	object oConsole = GetObjectByTag("DroCon", 0);
	object oAirlockDummy = GetObjectByTag("AirlockInv", 0);
	if (GetIsObjectValid(oAirlockDummy)) {
		AssignCommand(GetFirstPC(), ClearAllActions());
		AssignCommand(GetFirstPC(), PlayAnimation(19, 1.0, 1.0));
		AssignCommand(oAirlockDummy, ClearAllActions());
		AssignCommand(oAirlockDummy, ActionStartConversation(GetPCSpeaker(), "airlock", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
	DestroyObject(oConsole, 0.0, 1, 0.0, 0);
}

void main() {
	object oConsole = GetObjectByTag("DroCon", 0);
	effect efExplosion = EffectVisualEffect(VFX_FNF_GRENADE_FRAGMENTATION, FALSE);
	location lConsole = GetLocation(oConsole);
	DelayCommand(1.5, ApplyEffectAtLocation(0, efExplosion, lConsole, 0.0));
	DelayCommand(2.0, DestroyAirlockConsole());
	object oSpeaker = GetPCSpeaker();
	object oCombatDummy = GetObjectByTag("MainInv", 0);
	if ((GetIsObjectValid(oCombatDummy) == 0)) {
		oCombatDummy = OBJECT_SELF;
	}
	ChangeToStandardFaction(oCombatDummy, 1);
	AssignCommand(oSpeaker, ClearAllActions());
	AssignCommand(oSpeaker, ActionAttack(oCombatDummy, 0));
}
