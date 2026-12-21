#include "k_inc_utility"
#include "k_inc_kor33"

int StartingConditional() {
	int bResult = (GetTalkedToSecondPilotGlobal() == 1);
	return bResult;
}
