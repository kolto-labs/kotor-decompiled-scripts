#include "k_inc_utility"

void main() {
	string sParam = GetScriptStringParameter();
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	int nParam3 = GetScriptParameter(3);
	int nParam4 = GetScriptParameter(4);
	if ((sParam == "")) {
		sParam = GetTag(OBJECT_SELF);
	}
	string string4 = ("wp_" + sParam);
	object object1 = GetObjectByTag(sParam, nParam3);
	if (nParam4) {
		DelayCommand(IntToFloat(nParam2), ActionDoCommand(SetCommandable(1, object1)));
	}
	DelayCommand(IntToFloat(nParam2), AssignCommand(object1, ActionForceMoveToObject(GetObjectByTag(string4, 0), nParam1, 1.0, 30.0)));
	if (nParam4) {
		DelayCommand(IntToFloat(nParam2), SetCommandable(0, object1));
	}
}
