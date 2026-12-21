#include "k_inc_utility"

void main() {
	object oExiting = GetExitingObject();
	if ((GetTag(oExiting) == "unk41_rancord")) {
		SignalEvent(oExiting, EventUserDefined(HOSTILE_RETREAT));
	}
}
