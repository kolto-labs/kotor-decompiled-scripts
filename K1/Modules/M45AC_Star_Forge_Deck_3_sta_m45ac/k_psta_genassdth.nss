#include "k_inc_debug"

void main() {
	int nGlobal = GetGlobalNumber("STA_GENERATORS");
	nGlobal = (nGlobal + 1);
	SetGlobalNumber("STA_GENERATORS", nGlobal);
	Db_PostString(("Generators Dead: " + IntToString(nGlobal)), 10, 10, 5.0);
	if ((nGlobal >= 6)) {
		object oSta45c_sta45d = GetObjectByTag("sta45c_sta45d", 0);
		SetLocked(oSta45c_sta45d, 0);
	}
}
