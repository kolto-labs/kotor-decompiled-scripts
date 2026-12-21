#include "k_inc_utility"

int StartingConditional() {
	int int1;
	int nGlobal = GetGlobalNumber("KOR38A_REPAIRDICE");
	int1 = (AutoDC(nGlobal, 0, GetPCSpeaker()) == 1);
	nGlobal = (nGlobal + 2);
	SetGlobalNumber("KOR38A_REPAIRDICE", nGlobal);
	return int1;
}
