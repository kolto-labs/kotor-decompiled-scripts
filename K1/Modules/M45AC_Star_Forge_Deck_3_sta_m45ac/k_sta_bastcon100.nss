#include "k_inc_debug"

int StartingConditional() {
	int int1;
	int nGlobal = GetGlobalNumber("Sta_BastConversion");
	Db_PostString(("Bast Conversion = " + IntToString(nGlobal)), 10, 10, 4.0);
	int1 = (nGlobal >= 10);
	return int1;
}
