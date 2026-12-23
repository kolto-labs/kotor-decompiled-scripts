#include "k_inc_kas"

int StartingConditional() {
	object oNearestKas24_pgener_01 = GetNearestObjectByTag("kas24_pgener_01", OBJECT_SELF, 1);
	if ((((GetIsObjectValid(oNearestKas24_pgener_01) == 0) || (GetDistanceToObject(oNearestKas24_pgener_01) >= 10.0)) || (GetPoacherAlarmLocal(oNearestKas24_pgener_01) == 0))) {
		return 1;
	}
	else {
		return 0;
	}
}
