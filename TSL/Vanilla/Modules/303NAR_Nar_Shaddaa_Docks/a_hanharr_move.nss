#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	object oHanharr = GetObjectByTag("Hanharr", 0);
	object oCantena_Band_01a = GetObjectByTag("Cantena_Band_01a", 0);
	if ((nParam1 == 1)) {
		SoundObjectFadeAndStop(oCantena_Band_01a, 1.0);
		DelayCommand(0.5, AssignCommand(oHanharr, ActionForceMoveToObject(GetObjectByTag("WP_HANHARR_VOGGA_1", 0), 0, 1.0, 30.0)));
	}
	if ((nParam1 == 2)) {
		DelayCommand(0.5, AssignCommand(oHanharr, ActionForceMoveToObject(GetObjectByTag("WP_HANHARR_VOGGA_2", 0), 0, 1.0, 30.0)));
		DelayCommand(2.0, AssignCommand(oHanharr, ActionPlayAnimation(19, 1.0, 0.0)));
	}
	if ((nParam1 == 3)) {
		AssignCommand(oHanharr, ClearAllActions());
		DelayCommand(0.5, AssignCommand(oHanharr, ActionForceMoveToObject(GetObjectByTag("WP_HANHARR_VOGGA_0", 0), 0, 1.0, 30.0)));
		DelayCommand(5.0, SoundObjectPlay(oCantena_Band_01a));
	}
}
