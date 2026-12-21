#include "k_inc_dan"

void main() {
	SignalEvent(GetObjectByTag("man26_sithsol", 0), EventUserDefined(10));
	SignalEvent(GetObjectByTag("man26_sithsol2", 0), EventUserDefined(10));
	SignalEvent(GetObjectByTag("man26_repsolar", 0), EventUserDefined(10));
	SignalEvent(GetObjectByTag("man26_repsol", 0), EventUserDefined(10));
	SignalEvent(GetObjectByTag("man26_repsol2", 0), EventUserDefined(10));
	SignalEvent(OBJECT_SELF, EventUserDefined(10));
}
