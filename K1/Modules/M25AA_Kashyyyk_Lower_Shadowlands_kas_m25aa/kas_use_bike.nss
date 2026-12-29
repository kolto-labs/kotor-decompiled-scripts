#include "k_inc_utility"

void main() {
	UT_ActionPauseConversation(3.0);
	AssignCommand(GetPartyMemberByIndex(0), PlayAnimation(15, 1.0, 1.5));
}
