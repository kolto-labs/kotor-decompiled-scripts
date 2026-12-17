#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oExiting = GetExitingObject();
	if ((((GetTag(GetEnteringObject()) == "unk42_rakbreed01") || (GetTag(GetEnteringObject()) == "unk42_rakbreed02")) || (GetTag(GetEnteringObject()) == "unk42_rakbreed03"))) {
		Db_PostString("research flee", 5, 5, 1.0);
		SignalEvent(oExiting, EventUserDefined(HOSTILE_RETREAT));
	}
	else {
		Db_PostString("not flee", 5, 5, 1.0);
	}
}
