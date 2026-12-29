#include "k_inc_utility"

void main() {
	object oDan_cut_zuulan = GetObjectByTag("dan_cut_zuulan", 0);
	UT_ActionPauseConversation(6.0);
	DelayCommand(3.1, AssignCommand(oDan_cut_zuulan, ClearAllActions()));
	DelayCommand(3.2, AssignCommand(oDan_cut_zuulan, ActionPlayAnimation(15, 1.0, 2.0)));
}
