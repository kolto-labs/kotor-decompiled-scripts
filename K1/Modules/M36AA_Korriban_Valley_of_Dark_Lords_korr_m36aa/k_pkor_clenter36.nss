#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int nGlobal = GetGlobalNumber("KOR_LASHOWE_PLOT");
	Db_PostString(("Lashowe= " + IntToString(nGlobal)), 10, 10, 4.0);
	if ((nGlobal == 2)) {
		object oK36_way_lashowe = GetObjectByTag("k36_way_lashowe", 0);
		location lLocation = GetLocation(oK36_way_lashowe);
		DelayCommand(1.0, UT_CreateObject(1, "kor36_lashowe", lLocation));
	}
}
