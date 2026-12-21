void RestorePlayerCharacter();

void RestorePlayerCharacter() {
	AurPostString("Switched to Player. Turning off T3m4", 5, 5, 5.0);
	object oT3M4 = GetObjectByTag("T3M4", 0);
	AssignCommand(oT3M4, ClearAllEffects());
	SwitchPlayerCharacter(NPC_PLAYER);
	SetNPCSelectability(NPC_T3_M4, FALSE);
}

void main() {
	AssignCommand(GetFirstPC(), ClearAllEffects());
	RestorePlayerCharacter();
	AssignCommand(GetFirstPC(), ClearAllEffects());
	DelayCommand(1.0, StartNewModule("101PER", "WP_ADMCON", "", "", "", "", "", ""));
}
