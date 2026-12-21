#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	UT_RemoveComputerSpikes(nParam1);
	SetLocalBoolean(OBJECT_SELF, 36, 1);
}
