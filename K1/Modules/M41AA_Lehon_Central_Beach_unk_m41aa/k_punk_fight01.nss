#include "k_inc_utility"

void main() {
	if ((GetGlobalBoolean("UNK_THEONE") == 1)) {
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		DestroyObject(GetObjectByTag("unk41_rancor", 0), 0.0, 1, 0.0);
		AssignCommand(GetObjectByTag("unk41_rancor2", 0), SetFacingPoint(GetPosition(GetObjectByTag("red1start", 0))));
		AssignCommand(GetObjectByTag("unk41_blackrak4", 0), SetFacingPoint(GetPosition(GetObjectByTag("red1start", 0))));
		CreateObject(1, "unk41_redrak1", GetLocation(GetObjectByTag("red1start", 0)), 0);
		CreateObject(1, "unk41_redrak2", GetLocation(GetObjectByTag("red2start", 0)), 0);
		CreateObject(1, "unk41_redrak3", GetLocation(GetObjectByTag("red3start", 0)), 0);
		AssignCommand(GetObjectByTag("unk41_redrak1", 0), SetFacingPoint(GetPosition(GetObjectByTag("unk41_rancor2", 0))));
		AssignCommand(GetObjectByTag("unk41_redrak2", 0), SetFacingPoint(GetPosition(GetObjectByTag("unk41_rancor2", 0))));
		AssignCommand(GetObjectByTag("unk41_redrak3", 0), SetFacingPoint(GetPosition(GetObjectByTag("unk41_rancor2", 0))));
		AssignCommand(GetObjectByTag("invish", 0), ActionStartConversation(GetFirstPC(), "unk41_fight", 0, 0, 0, "", "", "", "", "", ""));
		DelayCommand(0.2, DestroyObject(GetObjectByTag("fight1", 0), 0.0, 0, 0.0));
		DelayCommand(0.2, DestroyObject(GetObjectByTag("fight2", 0), 0.0, 0, 0.0));
	}
}
