#include "k_inc_debug"

void main() {
	int nGlobal = GetGlobalNumber("Sta_BastConversion");
	Db_PostString(("Bast Conversion = " + IntToString(nGlobal)), 10, 10, 4.0);
	SetGlobalNumber("Sta_BastConversion", (nGlobal + 2));
	SetGlobalBoolean("K_PSTA_SAIDLOVE", 1);
	object oPC = GetFirstPC();
	object oLWeapItem = GetItemInSlot(5, oPC);
}
