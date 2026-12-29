#include "k_inc_debug"

int StartingConditional() {
	int int1;
	Db_PostString(("UNK_REDHOSTILE = " + IntToString(GetGlobalBoolean("Unk_RedHostile"))), 5, 5, 5.0);
	int1 = (GetGlobalBoolean("Unk_RedHostile") == FALSE);
	return int1;
}
