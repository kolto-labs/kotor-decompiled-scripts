#include "k_inc_map_old"
#include "k_inc_generic"

void main() {
	object oPC = GetFirstPC();
	object oKas24_computer = GetObjectByTag("kas24_computer", 0);
	if ((GetGlobalBoolean("kas_ComputerDown") == 1)) {
		UT_StarMap4RunStarMapEarly();
	}
	else {
		ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", "");
	}
}
