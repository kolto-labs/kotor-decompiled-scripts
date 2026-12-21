#include "k_inc_utility"

void main() {
	object oDan_cut_zuulan = GetObjectByTag("dan_cut_zuulan", 0);
	UT_ActionPauseConversation(1.5);
	DelayCommand(0.2, AssignCommand(oDan_cut_zuulan, ActionEquipMostDamagingRanged(OBJECT_INVALID)));
}
