#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	Db_PostString("test run", 5, 5, 5.0);
	if ((GetGlobalBoolean("YAV_TEMP1") == 0)) {
		SignalEvent(GetObjectByTag("yav47_suvam", 0), EventUserDefined(2001));
		SetGlobalBoolean("YAV_TEMP1", 1);
	}
	else {
		SignalEvent(GetObjectByTag("yav47_suvam", 0), EventUserDefined(2002));
		SetGlobalBoolean("YAV_TEMP1", 0);
	}
}
