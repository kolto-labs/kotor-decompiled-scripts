#include "k_inc_utility"

void main() {
	object oExiting = GetExitingObject();
	int int1 = GetStandardFaction(oExiting);
	string sTag = GetTag(oExiting);
	if ((sTag == "lev40_sithstay")) {
		SignalEvent(oExiting, EventUserDefined(HOSTILE_RETREAT));
	}
}
