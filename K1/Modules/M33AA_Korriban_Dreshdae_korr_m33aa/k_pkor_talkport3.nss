#include "k_inc_utility"
#include "k_inc_kor33"

int StartingConditional() {
	int bResult = ((GetPortAuthorityTalkedToLocal() == 1) && (GetPortOpenGlobal() == 0));
	return bResult;
}
