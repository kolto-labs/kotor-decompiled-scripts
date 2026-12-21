#include "k_inc_kor35"

int StartingConditional() {
	int bResult = ((GetYuthuraState1() == 2) && (GetTestState() == 0));
	return bResult;
}
