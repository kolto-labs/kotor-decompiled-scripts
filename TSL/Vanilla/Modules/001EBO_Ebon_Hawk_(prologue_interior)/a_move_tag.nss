#include "k_inc_utility"

void main() {
	string sParam = GetScriptStringParameter();
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	int nParam3 = GetScriptParameter(3);
	if ((sParam == "")) {
		sParam = GetTag(OBJECT_SELF);
	}
	string string4 = ("wp_" + sParam);
	DelayCommand(IntToFloat(nParam2), AssignCommand(GetObjectByTag(sParam, nParam3), ActionForceMoveToObject(GetObjectByTag(string4, 0), nParam1, 1.0, 30.0)));
}
