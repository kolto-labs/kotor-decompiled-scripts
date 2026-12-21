#include "k_inc_utility"

void main() {
	object oUnk41_rakguide2 = GetObjectByTag("unk41_rakguide2", 0);
	object oUnk41_rakguide3 = GetObjectByTag("unk41_rakguide3", 0);
	object oUnk41_rakguide4 = GetObjectByTag("unk41_rakguide4", 0);
	object oUnk41_rakguide5 = GetObjectByTag("unk41_rakguide5", 0);
	UT_ActionPauseConversation(11.0);
	SetFacingPoint(GetPosition(GetObjectByTag("unk41_wpguide", 0)));
	PlayAnimation(4, 1.0, 11.1);
	DelayCommand(0.5, AssignCommand(oUnk41_rakguide2, PlayAnimation(4, 1.0, 11.0)));
	DelayCommand(0.8, AssignCommand(oUnk41_rakguide4, PlayAnimation(4, 1.0, 11.2)));
	DelayCommand(1.2, AssignCommand(oUnk41_rakguide5, PlayAnimation(4, 1.0, 11.0)));
	DelayCommand(1.5, AssignCommand(oUnk41_rakguide3, PlayAnimation(4, 1.0, 11.5)));
	SpawnAvailableNPC(4, GetLocation(GetObjectByTag("unk41_wpjolee", 0)));
	if ((GetGlobalNumber("DAN_JUHANI_PLOT") != 2)) {
		SpawnAvailableNPC(5, GetLocation(GetObjectByTag("unk41_wpjuhani", 0)));
	}
}
