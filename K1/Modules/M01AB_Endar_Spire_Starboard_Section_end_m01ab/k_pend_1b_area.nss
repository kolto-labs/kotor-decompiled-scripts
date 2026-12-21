#include "k_inc_end"

void main() {
	if (((GetEnteringObject() == GetFirstPC()) && HasNeverTriggered())) {
		RevealMap([0.0,0.0,0.0], 0xFFFFFFFF);
		SetMinOneHP(GetFirstPC(), 0);
		SignalEvent(OBJECT_SELF, EventUserDefined(10));
	}
}
