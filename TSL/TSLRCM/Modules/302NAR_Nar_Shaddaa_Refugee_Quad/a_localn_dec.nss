#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	if ((nParam2 == 0)) {
		nParam2 = 1;
	}
	SetLocalNumber(OBJECT_SELF, nParam1, (GetLocalNumber(OBJECT_SELF, nParam1) - nParam2));
}
