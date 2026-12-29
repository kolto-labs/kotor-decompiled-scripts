#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oPC = GetFirstPC();
	object oKas25_ritualtalk = GetObjectByTag("kas25_ritualtalk", 0);
	SignalEvent(OBJECT_SELF, EventUserDefined(100));
}
