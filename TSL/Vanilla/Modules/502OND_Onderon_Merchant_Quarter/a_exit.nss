#include "k_inc_utility"

void main() {
	string sParam = GetScriptStringParameter();
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	int nParam3 = GetScriptParameter(3);
	if ((sParam == "")) {
		sParam = "SW_EXIT";
	}
	if (nParam3) {
		ActionDoCommand(SetCommandable(1, OBJECT_SELF));
	}
	ActionForceMoveToObject(GetObjectByTag(sParam, 0), nParam1, 1.0, 30.0);
	if (nParam3) {
		SetCommandable(0, OBJECT_SELF);
	}
	if ((!nParam2)) {
		ActionDoCommand(SetCommandable(1, OBJECT_SELF));
		ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0));
		SetCommandable(0, OBJECT_SELF);
	}
	else {
		DelayCommand(IntToFloat(nParam2), ActionDoCommand(SetCommandable(1, OBJECT_SELF)));
		DelayCommand(IntToFloat(nParam2), DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0));
	}
}
