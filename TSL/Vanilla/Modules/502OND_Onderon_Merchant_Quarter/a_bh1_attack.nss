#include "k_inc_generic"

void main() {
	object oBh_thug2;
	DelayCommand(0.2, ActionMoveToObject(GetObjectByTag("wp_bh1_run2", 0), 0, 1.0));
	int int1 = 0;
	while ((int1 <= 6)) {
		oBh_thug2 = GetObjectByTag("bh_thug1", int1);
		if (GetIsObjectValid(oBh_thug2)) {
			DelayCommand(0.1, AssignCommand(oBh_thug2, ActionMoveToObject(GetObjectByTag("wp_bh1_run1", 0), 1, 1.0)));
			DelayCommand(0.2, ChangeToStandardFaction(oBh_thug2, 1));
		}
		(int1++);
	}
	int1 = 0;
	while ((int1 < 3)) {
		oBh_thug2 = GetObjectByTag("bh_thug2", int1);
		if (GetIsObjectValid(oBh_thug2)) {
			DelayCommand(0.2, ChangeToStandardFaction(oBh_thug2, 1));
		}
		(int1++);
	}
}
