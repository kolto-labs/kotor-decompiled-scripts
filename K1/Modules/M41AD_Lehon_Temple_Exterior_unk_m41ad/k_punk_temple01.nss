#include "k_inc_utility"

void main() {
	UT_ActionPauseConversation(5.0);
	SetFacing(GetFacing(GetObjectByTag("unk41_wpguide", 0)));
	AssignCommand(GetObjectByTag("unk41_rakguide2", 0), SetFacing(GetFacing(GetObjectByTag("unk41_wpguide2", 0))));
	AssignCommand(GetObjectByTag("unk41_rakguide3", 0), SetFacing(GetFacing(GetObjectByTag("unk41_wpguide3", 0))));
	AssignCommand(GetObjectByTag("unk41_rakguide4", 0), SetFacing(GetFacing(GetObjectByTag("unk41_wpguide4", 0))));
	AssignCommand(GetObjectByTag("unk41_rakguide5", 0), SetFacing(GetFacing(GetObjectByTag("unk41_wpguide5", 0))));
	AssignCommand(GetPCSpeaker(), JumpToLocation(GetLocation(GetObjectByTag("unk_pcjump_start", 0))));
	DelayCommand(0.2, AssignCommand(GetPCSpeaker(), ActionMoveToLocation(GetLocation(GetObjectByTag("unk41_wppc", 0)), 0)));
	object oAreaObject = GetFirstObjectInArea(GetArea(GetFirstPC()), 1);
	if (GetIsObjectValid(GetObjectByTag("unk41_rakguide", 0))) {
		while ((oAreaObject != OBJECT_INVALID)) {
			if (((GetStandardFaction(oAreaObject) == 1) || (GetStandardFaction(oAreaObject) == 3))) {
				DestroyObject(oAreaObject, 0.0, 1, 0.0);
			}
			oAreaObject = GetNextObjectInArea(GetArea(GetFirstPC()), 1);
		}
	}
}
