#include "k_inc_debug"

int StartingConditional() {
	int int1;
	Db_PostString(("TAR_DIA = " + IntToString(GetGlobalNumber("Tar_Dia"))), 5, 5, 5.0);
	int1 = (GetGlobalNumber("Tar_Dia") >= 30);
	return int1;
}
