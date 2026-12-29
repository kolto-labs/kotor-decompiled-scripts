#include "k_inc_utility"
#include "k_inc_generic"

void sub3(int intParam1, object objectParam2);
int sub1(object objectParam1);

void sub3(int intParam1, object objectParam2) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(objectParam2, SW_PLOT_BOOLEAN_02, intParam1);
	}
	return;
}

int sub1(object objectParam1) {
	return UT_GetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_02);
}

void main() {
	object oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	object object3;
	while (GetIsObjectValid(oAreaObject) == TRUE) {
		if ((GetTag(oAreaObject) == "kas24_pgener_01") && (sub1(oAreaObject) == 1)) {
			object3 = oAreaObject;
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
	sub3(0, OBJECT_SELF);
	ApplyEffectToObject(0, EffectDamage((GetCurrentHitPoints(object3) - 1), 8, 0), object3, 0.0);
	ActionAttack(object3, 0);
	ActionDoCommand(ApplyEffectToObject(0, EffectDamage(GetCurrentHitPoints(object3), 8, 0), object3, 0.0));
	ActionDoCommand(ChangeToStandardFaction(OBJECT_SELF, 5));
}
