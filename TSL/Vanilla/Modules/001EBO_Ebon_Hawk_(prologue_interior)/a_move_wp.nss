#include "k_inc_utility"

void main() {
	string sParam = GetScriptStringParameter();
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	if ((sParam == "")) {
		sParam = ("wp_" + GetTag(OBJECT_SELF));
	}
	DelayCommand(IntToFloat(nParam2), ActionForceMoveToObject(GetObjectByTag(sParam, 0), nParam1, 1.0, 30.0));
}
