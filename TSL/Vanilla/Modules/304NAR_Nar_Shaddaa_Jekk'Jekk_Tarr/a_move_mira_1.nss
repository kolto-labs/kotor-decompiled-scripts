#include "k_inc_utility"

void main() {
	string sParam = GetScriptStringParameter();
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	if ((sParam == "")) {
		sParam = "WP_VISQUIS_PC_JUMP";
	}
	DelayCommand(0.5, AssignCommand(GetObjectByTag("Mira", 0), ActionForceMoveToObject(GetObjectByTag(sParam, 0), 0, 1.0, 30.0)));
}
