#include "k_inc_utility"

void main() {
	object oSta45c_malak = GetObjectByTag("sta45c_malak", 0);
	UT_ActionPauseConversation(9.0);
	DelayCommand(6.0, AssignCommand(oSta45c_malak, PlayAnimation(8, 1.0, 3.0)));
}
