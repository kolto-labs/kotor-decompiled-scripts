#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	object oKreia = GetObjectByTag("Kreia", 0);
	if ((nParam1 == 0)) {
		DelayCommand(0.5, AssignCommand(oKreia, ActionJumpToObject(GetWaypointByTag("WP_KREIA_JEDI_0"), 0)));
	}
	if ((nParam1 == 1)) {
		DelayCommand(0.5, AssignCommand(oKreia, ActionForceMoveToObject(GetObjectByTag("WP_KREIA_JEDI_1", 0), 0, 1.0, 30.0)));
	}
	if ((nParam1 == 2)) {
		DelayCommand(0.5, AssignCommand(oKreia, ActionForceMoveToObject(GetObjectByTag("WP_KREIA_JEDI_2", 0), 0, 1.0, 30.0)));
	}
	if ((nParam1 == 3)) {
		DelayCommand(0.5, AssignCommand(oKreia, ActionForceMoveToObject(GetObjectByTag("WP_KREIA_JEDI_3", 0), 0, 1.0, 30.0)));
	}
	if ((nParam1 == 4)) {
		DelayCommand(0.5, AssignCommand(oKreia, ActionForceMoveToObject(GetObjectByTag("WP_KREIA_JEDI_4", 0), 0, 1.0, 30.0)));
	}
	if ((nParam1 == 5)) {
		DelayCommand(0.5, AssignCommand(oKreia, ActionForceMoveToObject(GetObjectByTag("WP_KREIA_END_1", 0), 0, 1.0, 30.0)));
	}
	if ((nParam1 == 6)) {
		DelayCommand(0.5, AssignCommand(oKreia, ActionForceMoveToObject(GetObjectByTag("WP_KREIA_JEDI_2", 0), 0, 1.0, 30.0)));
	}
}
