#include "k_inc_utility"
#include "k_inc_generic_v1"

void sub4(string stringParam1) {
	int int1 = 1;
	object object1 = GetNearestObjectByTag(stringParam1, OBJECT_SELF, 1);
	while (GetIsObjectValid(object1)) {
		ChangeToStandardFaction(object1, 2);
		(int1++);
		object1 = GetNearestObjectByTag(stringParam1, OBJECT_SELF, int1);
	}
}

void sub5(string stringParam1) {
	int int1 = 1;
	object object1 = GetNearestObjectByTag(stringParam1, OBJECT_SELF, 1);
	while (GetIsObjectValid(object1)) {
		ChangeToStandardFaction(object1, 4);
		(int1++);
		object1 = GetNearestObjectByTag(stringParam1, OBJECT_SELF, int1);
	}
}

void main() {
	int int1 = UT_DeterminesItemCost(10, 0);
	int int3 = 1;
	object oNearestMan28_turret01;
	UT_RemoveComputerSpikes(int1);
	UT_SetPlotBooleanFlag(OBJECT_SELF, 5, 1);
	sub4("man28_pdroid");
	sub5("man28_turret01");
	oNearestMan28_turret01 = GetNearestObjectByTag("man28_pdroid", OBJECT_SELF, 1);
	while (GetIsObjectValid(oNearestMan28_turret01)) {
		AssignCommand(oNearestMan28_turret01, GN_DetermineCombatRound(OBJECT_INVALID));
		DelayCommand(0.5, ApplyEffectToObject(0, EffectVisualEffect(4003, 0), oNearestMan28_turret01, 0.0));
		(int3++);
		oNearestMan28_turret01 = GetNearestObjectByTag("man28_pdroid", OBJECT_SELF, int3);
	}
	int3 = 1;
	oNearestMan28_turret01 = GetNearestObjectByTag("man28_turret01", OBJECT_SELF, 1);
	while (GetIsObjectValid(oNearestMan28_turret01)) {
		AssignCommand(oNearestMan28_turret01, GN_DetermineCombatRound(OBJECT_INVALID));
		(int3++);
		oNearestMan28_turret01 = GetNearestObjectByTag("man28_turret01", OBJECT_SELF, int3);
	}
}
