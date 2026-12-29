#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	SetLocalNumber(OBJECT_SELF, nParam1, nParam2);
}
