#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object oLev40_airlock1 = GetObjectByTag("lev40_airlock1", 0);
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		if (GetGlobalBoolean("LEV_SPACESUIT")) {
			ApplyEffectToObject(1, EffectDamageImmunityIncrease(8, 100), GetFirstPC(), 45.0);
		}
		else {
			ApplyEffectToObject(1, EffectDamageImmunityIncrease(8, 100), GetFirstPC(), 5.0);
		}
		SetGlobalBoolean("LEV_SPACEWALKING", 1);
		AssignCommand(oLev40_airlock1, ActionCloseDoor(oLev40_airlock1));
	}
}
