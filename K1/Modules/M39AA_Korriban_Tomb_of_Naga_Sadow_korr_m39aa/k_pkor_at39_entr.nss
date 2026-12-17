#include "k_inc_debug"

void main() {
	object oPC = GetFirstPC();
	int nGlobal = GetGlobalNumber("KOR_START_FINAL");
	Db_PostString(("Final Number = " + IntToString(nGlobal)), 10, 10, 4.0);
	if (((nGlobal != 2) && (GetEnteringObject() == oPC))) {
		StartNewModule("korr_m36aa", "K36_WAY_K39", "", "", "", "", "", "");
	}
}
