#include "k_inc_utility"

// Prototypes
void sub1();

void sub1() {
	object oNPC = GetPartyMemberByIndex(1);
	object object3 = GetPartyMemberByIndex(2);
	int int1 = 0;
	while ((int1 <= 8)) {
		RemovePartyMember(int1);
		(int1++);
	}
	DestroyObject(oNPC, 0.0, 1, 0.0);
	DestroyObject(object3, 0.0, 1, 0.0);
	ClearAllActions();
	ActionJumpToObject(GetObjectByTag("tar11_wppcsleep", 0), 0);
	CreateObject(1, "tar11_csvulkar", GetLocation(GetObjectByTag("tar11_wpcsvulkar", 0)), 0);
}

void main() {
	SetGlobalFadeOut(6.0, 1.0, 0.0, 0.0, 0.0);
	DelayCommand(7.0, AssignCommand(GetFirstPC(), sub1()));
	ActionPauseConversation();
	ActionWait(7.0);
	ActionResumeConversation();
}
