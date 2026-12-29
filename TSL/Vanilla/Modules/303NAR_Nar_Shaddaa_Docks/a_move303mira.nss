#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	object oHanharr = GetObjectByTag("Hanharr", 0);
	object oMira = GetObjectByTag("Mira", 0);
	if ((nParam1 == 1)) {
		DelayCommand(0.5, AssignCommand(oHanharr, ActionForceMoveToObject(GetObjectByTag("WP_303MIRA_HANHARR_1", 0), 0, 1.0, 30.0)));
	}
	if ((nParam1 == 2)) {
		DelayCommand(0.5, AssignCommand(oMira, ActionForceMoveToObject(GetObjectByTag("WP_303MIRA_MIRA_1", 0), 0, 1.0, 30.0)));
		DelayCommand(0.5, AssignCommand(oHanharr, ActionDoCommand(AssignCommand(oMira, SetFacingPoint(GetPosition(oHanharr))))));
	}
	if ((nParam1 == 3)) {
		DelayCommand(0.5, AssignCommand(oHanharr, ActionForceMoveToObject(GetObjectByTag("WP_303MIRA_MIRA_0", 0), 0, 1.0, 30.0)));
		DelayCommand(2.5, AssignCommand(oHanharr, ActionDoCommand(AssignCommand(oMira, SetFacingPoint(GetPosition(oHanharr))))));
		DelayCommand(2.5, AssignCommand(oHanharr, ActionDoCommand(SetFacingPoint(GetPosition(oMira)))));
	}
	if ((nParam1 == 4)) {
		DelayCommand(0.5, AssignCommand(oHanharr, ActionForceMoveToObject(GetObjectByTag("WP_303MIRA_HANHARR_0", 0), 0, 1.0, 30.0)));
	}
}
