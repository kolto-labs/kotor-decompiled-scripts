#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(5, 0);
	UT_RemoveComputerSpikes(nAmount);
	SetGlobalBoolean("DAN_SC", 1);
	if ((GetGlobalBoolean("DAN_NSENT") == 1)) {
		UT_MakeInsane("dan16_sent2");
	}
	else {
		UT_MakeHostile1("dan16_sent2");
	}
	if ((GetGlobalBoolean("DAN_SSENT") == 1)) {
		UT_MakeInsane("dan16_sent1");
	}
	else {
		UT_MakeHostile1("dan16_sent1");
	}
	if ((GetGlobalBoolean("DAN_CSENT") == 1)) {
		UT_MakeInsane("dan16_room2");
	}
	else {
		UT_MakeHostile1("dan16_room2");
	}
	if ((GetGlobalBoolean("DAN_RSENT") == 1)) {
		UT_MakeInsane("dan16_room3");
	}
	else {
		UT_MakeHostile1("dan16_room3");
	}
	if ((GetGlobalBoolean("DAN_TSENT") == 1)) {
		UT_MakeInsane("dan16_room1");
	}
	else {
		UT_MakeHostile1("dan16_room1");
	}
	UT_SetPlotBooleanFlag(OBJECT_SELF, 9, 1);
	DelayCommand(0.5, ActionPlayAnimation(201, 1.0, 0.0));
	DelayCommand(0.5, UT_OverloadConduit("ComputerPanel", 5.0, 1));
}
