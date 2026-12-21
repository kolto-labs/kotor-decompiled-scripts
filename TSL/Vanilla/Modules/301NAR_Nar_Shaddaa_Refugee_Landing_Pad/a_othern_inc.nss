#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	string sParam = GetScriptStringParameter();
	object object1;
	if ((sParam == "")) {
		object1 = OBJECT_SELF;
	}
	else {
		object1 = GetObjectByTag(sParam, 0);
	}
	if ((nParam2 == 0)) {
		nParam2 = 1;
	}
	SetLocalNumber(object1, nParam1, (GetLocalNumber(object1, nParam1) + nParam2));
}
