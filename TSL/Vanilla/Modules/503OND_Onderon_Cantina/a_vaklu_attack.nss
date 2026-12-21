#include "k_inc_ai_old"

void main() {
	int int1;
	object oVaklu_troop;
	int1 = 0;
	while ((int1 <= 4)) {
		oVaklu_troop = GetObjectByTag("vaklu_troop", int1);
		AssignCommand(oVaklu_troop, ClearAllEffects());
		ChangeToStandardFaction(oVaklu_troop, 1);
		AssignCommand(oVaklu_troop, GN_OldDetermineCombatRound(OBJECT_INVALID));
		(int1++);
	}
	object oCol_tobin = GetObjectByTag("col_tobin", 0);
	AssignCommand(oCol_tobin, ClearAllActions());
	ActionDoCommand(DestroyObject(oCol_tobin, 0.0, 0, 0.0, 0));
	AssignCommand(oCol_tobin, SetCommandable(0, OBJECT_SELF));
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0));
	SetCommandable(0, OBJECT_SELF);
	SetGlobalNumber("502OND_End_First", 2);
	SetGlobalNumber("503OND_Tobin_Battle", 1);
}
