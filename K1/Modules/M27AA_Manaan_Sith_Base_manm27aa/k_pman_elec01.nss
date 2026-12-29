#include "k_inc_utility"

void sub1(string stringParam1);

void sub1(string stringParam1) {
	effect effect1 = EffectDroidStun();
	int int1 = 1;
	object object1 = GetNearestObjectByTag(stringParam1, OBJECT_SELF, 1);
	while (GetIsObjectValid(object1)) {
		ApplyEffectToObject(2, effect1, object1, 0.0);
		(int1++);
		object1 = GetNearestObjectByTag(stringParam1, OBJECT_SELF, int1);
	}
}

void main() {
	SetGlobalBoolean("MAN_LOWCOMP", 0);
	SetGlobalBoolean("MAN_TOPCOMP", 0);
	if (GetGlobalBoolean("MAN_SEO") == TRUE) {
		sub1("man27_adroid01");
		sub1("Drdmktwo");
	}
	else {
		if (GetGlobalBoolean("MAN_SE") == TRUE) {
			UT_MakeInsane("man27_adroid01");
			UT_MakeInsane("Drdmktwo");
		}
		else {
			UT_MakeHostile1("man27_adroid01");
			UT_MakeHostile1("Drdmktwo");
		}
	}
	if (GetGlobalBoolean("MAN_FCO") == TRUE) {
		sub1("man27_room1");
	}
	else {
		if (GetGlobalBoolean("MAN_FC") == TRUE) {
			UT_MakeInsane("man27_room1");
		}
		else {
			UT_MakeHostile1("man27_room1");
		}
	}
	if (GetGlobalBoolean("MAN_DIO") == TRUE) {
		sub1("man27_room2");
	}
	else {
		if (GetGlobalBoolean("MAN_DI") == TRUE) {
			UT_MakeInsane("man27_room2");
		}
		else {
			UT_MakeHostile1("man27_room2");
		}
	}
	UT_SetPlotBooleanFlag(OBJECT_SELF, 9, 1);
	DelayCommand(0.5, ActionPlayAnimation(201, 1.0, 0.0));
	DelayCommand(0.5, UT_OverloadConduit("comp", 30.0, 1));
}
