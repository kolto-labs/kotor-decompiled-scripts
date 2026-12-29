#include "k_inc_utility"

void main() {
	object oExiting = GetExitingObject();
	int int1 = GetStandardFaction(oExiting);
	string string1 = GetTag(oExiting);
	if ((string1 == "lev40_sithstay")) {
		SignalEvent(oExiting, EventUserDefined(HOSTILE_RETREAT));
	}
}
