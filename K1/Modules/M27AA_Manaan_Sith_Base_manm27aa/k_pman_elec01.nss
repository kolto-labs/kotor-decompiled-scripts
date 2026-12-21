#include "k_inc_utility"

void main() {
	SetGlobalBoolean("MAN_LOWCOMP", 0);
	SetGlobalBoolean("MAN_TOPCOMP", 0);
	if ((GetGlobalBoolean("MAN_SEO") == 1)) {
		UT_MakeNeutral("man27_adroid01");
		UT_MakeNeutral("Drdmktwo");
	}
	else {
		if ((GetGlobalBoolean("MAN_SE") == 1)) {
			UT_MakeInsane("man27_adroid01");
			UT_MakeInsane("Drdmktwo");
		}
		else {
			UT_MakeHostile1("man27_adroid01");
			UT_MakeHostile1("Drdmktwo");
		}
	}
	if ((GetGlobalBoolean("MAN_FCO") == 1)) {
		UT_MakeNeutral("man27_room1");
	}
	else {
		if ((GetGlobalBoolean("MAN_FC") == 1)) {
			UT_MakeInsane("man27_room1");
		}
		else {
			UT_MakeHostile1("man27_room1");
		}
	}
	if ((GetGlobalBoolean("MAN_DIO") == 1)) {
		UT_MakeNeutral("man27_room2");
	}
	else {
		if ((GetGlobalBoolean("MAN_DI") == 1)) {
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
