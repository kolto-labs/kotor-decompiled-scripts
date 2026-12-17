#include "k_inc_utility"

void main() {
	object oBastilla03 = GetObjectByTag("Bastilla03", 0);
	location location1 = GetLocation(GetObjectByTag("tar_bast_guard_p_wp", 0));
	UT_ActionPauseConversation(6.0);
	DelayCommand(1.0, AssignCommand(oBastilla03, PlayAnimation(19, 1.0, 6.0)));
}
