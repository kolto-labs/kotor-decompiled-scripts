#include "k_inc_utility"

void main() {
	object oKor_bandon_thug1 = GetObjectByTag("kor_bandon_thug1", 0);
	object oKor_bandon_thug2 = GetObjectByTag("kor_bandon_thug2", 0);
	object oKor_bandon = GetObjectByTag("kor_bandon", 0);
	UT_ActionPauseConversation(2.5);
	DelayCommand(0.2, AssignCommand(oKor_bandon_thug1, ActionEquipMostDamagingMelee(OBJECT_INVALID, 0)));
	DelayCommand(0.5, AssignCommand(oKor_bandon_thug2, ActionEquipMostDamagingMelee(OBJECT_INVALID, 0)));
	DelayCommand(0.8, AssignCommand(oKor_bandon, ActionEquipMostDamagingMelee(OBJECT_INVALID, 0)));
}
