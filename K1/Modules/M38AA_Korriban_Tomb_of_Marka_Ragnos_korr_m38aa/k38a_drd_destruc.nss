#include "k_inc_generic_v1"
#include "k_inc_utility"

void main() {
	object oK38a_door_locked = GetObjectByTag("k38a_door_locked", 0);
	SetLocked(oK38a_door_locked, 0);
	SetGlobalNumber("KOR_ROGUE_DROID", 2);
	object oPC = GetFirstPC();
	object oKor38a_wardroid2 = GetObjectByTag("kor38a_wardroid2", 0);
	object oKor38a_wardroid3 = GetObjectByTag("kor38a_wardroid3", 0);
	UT_DarkSml(oPC);
	ChangeToStandardFaction(oKor38a_wardroid2, 1);
	ChangeToStandardFaction(oKor38a_wardroid3, 1);
	DelayCommand(0.5, AssignCommand(oKor38a_wardroid2, GN_DetermineCombatRound(oPC)));
	DelayCommand(0.5, AssignCommand(oKor38a_wardroid3, GN_DetermineCombatRound(oPC)));
	object oKor38_door7stat;
	object oKor38a_trapdroid;
	int int1 = 0;
	while (int1 < 3) {
		oKor38_door7stat = GetObjectByTag("kor38_door7stat", int1);
		SetLocked(oKor38_door7stat, 0);
		AssignCommand(oKor38_door7stat, ActionOpenDoor(oK38a_door_locked));
		oKor38a_trapdroid = GetObjectByTag("kor38a_trapdroid", int1);
		ChangeToStandardFaction(oKor38a_trapdroid, 1);
		AssignCommand(oKor38a_trapdroid, ActionAttack(oPC, 0));
		(int1++);
	}
	DelayCommand(1.0, ApplyEffectToObject(0, EffectDeath(0, 1), OBJECT_SELF, 0.0));
}
