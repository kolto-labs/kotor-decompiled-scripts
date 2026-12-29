#include "k_inc_dan"

void main() {
	if (GetEliseDroidReturned()) {
		SetGlobalBoolean("DAN_ELISE_COMPOUND", 1);
		SignalEvent(GetObjectByTag("dan14_elise", 0), EventUserDefined(10));
		SignalEvent(GetObjectByTag("dan14_c8692", 0), EventUserDefined(10));
	}
}
