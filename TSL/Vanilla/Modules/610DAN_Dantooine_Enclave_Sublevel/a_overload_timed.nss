#include "k_inc_utility"

void main() {
	string sParam = GetScriptStringParameter();
	int nParam1 = GetScriptParameter(1);
	ActionWait(IntToFloat(nParam1));
	ActionDoCommand(UT_OverloadConduit(sParam, 10.0, 1));
	ActionDoCommand(DestroyObject(GetObjectByTag(sParam, 0), 1.0, 1, 0.0, 0));
}
