#include "k_inc_utility"

void main() {
	UT_ActionPauseConversation(1.0);
	AssignCommand(GetFirstPC(), ClearAllActions());
	AssignCommand(GetObjectByTag("Carth", 0), ClearAllActions());
	AssignCommand(GetObjectByTag("Bastila", 0), ClearAllActions());
	DelayCommand(0.5, AssignCommand(GetFirstPC(), JumpToLocation(GetLocation(GetObjectByTag("lev40_party0", 0)))));
	DelayCommand(0.5, AssignCommand(GetObjectByTag("Carth", 0), JumpToLocation(GetLocation(GetObjectByTag("lev40_party1", 0)))));
	DelayCommand(0.5, AssignCommand(GetObjectByTag("Bastila", 0), JumpToLocation(GetLocation(GetObjectByTag("lev40_party2", 0)))));
}
