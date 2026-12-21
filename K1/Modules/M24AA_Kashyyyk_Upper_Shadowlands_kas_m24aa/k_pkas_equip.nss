#include "k_inc_utility"

void main() {
	object oKas_bandon_thug1 = GetObjectByTag("kas_bandon_thug1", 0);
	object oKas_bandon_thug2 = GetObjectByTag("kas_bandon_thug2", 0);
	object oKas_bandon = GetObjectByTag("kas_bandon", 0);
	UT_ActionPauseConversation(2.5);
	DelayCommand(0.2, AssignCommand(oKas_bandon_thug1, ActionEquipMostDamagingMelee(OBJECT_INVALID, 0)));
	DelayCommand(0.5, AssignCommand(oKas_bandon_thug2, ActionEquipMostDamagingMelee(OBJECT_INVALID, 0)));
	DelayCommand(0.8, AssignCommand(oKas_bandon, ActionEquipMostDamagingMelee(OBJECT_INVALID, 0)));
}
