#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	if (GetLocalBoolean(GetObjectByTag("202_tsf_pc", 0), nParam1)) {
		return 1;
	}
	return 0;
}
