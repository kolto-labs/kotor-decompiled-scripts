#include "k_inc_utility"
#include "k_inc_generic"

void main() {

	SetGlobalFadeOut();

	SetPartyLeader(-1);

	DelayCommand(0.1, AssignCommand(GetFirstPC(), ActionJumpToLocation(GetLocation(GetObjectByTag("mastwp", 0)))));

	NoClicksFor(0.5);

	DelayCommand(0.3, UT_NPC_InitConversation("darkjedi443", "", OBJECT_INVALID));
}
