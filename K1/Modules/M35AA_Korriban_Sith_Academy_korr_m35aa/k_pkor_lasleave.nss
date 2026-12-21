#include "k_inc_debug"

void main() {
	SetGlobalNumber("KOR_LASHOWE_PLOT", 2);
	object oK35_WAY_K36 = GetObjectByTag("K35_WAY_K36", 0);
	ActionMoveToObject(oK35_WAY_K36, 1, 1.0);
	int nGlobal = GetGlobalNumber("KOR_LASHOWE_PLOT");
	Db_PostString(("Lashowe= " + IntToString(nGlobal)), 10, 10, 4.0);
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
	SetCommandable(0, OBJECT_SELF);
}
