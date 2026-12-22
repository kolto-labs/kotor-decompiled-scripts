#include "k_inc_generic"

void main() {
	int int1 = 0;
	object oKas_bandon_thug1 = GetObjectByTag("kas_bandon_thug1", 0);
	object oKas_bandon_thug2 = GetObjectByTag("kas_bandon_thug2", 0);
	if (GetIsObjectValid(oKas_bandon_thug1)) {
		ChangeToStandardFaction(oKas_bandon_thug1, 1);
		DelayCommand(0.5, AssignCommand(oKas_bandon_thug1, ClearAllActions()));
		DelayCommand(0.5, AssignCommand(oKas_bandon_thug1, ActionMoveToObject(GetFirstPC(), 1, 1.0)));
	}
	if (GetIsObjectValid(oKas_bandon_thug2)) {
		ChangeToStandardFaction(oKas_bandon_thug2, 1);
		DelayCommand(0.5, AssignCommand(oKas_bandon_thug2, ClearAllActions()));
		DelayCommand(0.5, AssignCommand(oKas_bandon_thug2, ActionMoveToObject(GetFirstPC(), 1, 1.0)));
	}
	ChangeToStandardFaction(GetObjectByTag("kas_bandon", 0), 1);
	DelayCommand(0.5, ClearAllActions());
	DelayCommand(0.5, AssignCommand(GetObjectByTag("kas_bandon", 0), ActionMoveToObject(GetFirstPC(), 1, 1.0)));
}
