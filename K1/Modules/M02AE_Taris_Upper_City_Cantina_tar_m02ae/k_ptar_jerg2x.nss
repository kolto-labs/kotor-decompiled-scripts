#include "k_inc_tar"
#include "k_inc_tar_scene"

void main() {
	object oAngryWoman;
	object oJergan = OBJECT_SELF;
	TakeGoldFromCreature(20, GetPCSpeaker(), 0);
	SetGlobalNumber("Tar_Jergan", 2);
	TAR_SetActorForCleanup(OBJECT_SELF);
	DelayCommand(6.0, DestroyObject(oJergan, 0.0, 0, 0.0));
	TAR_PlotMoveObject(GetObjectByTag("tar02_swnpcext", 0), 1);
	oAngryWoman = CreateObject(1, "tar02_angrywom21", GetLocation(GetObjectByTag("tar02_wpangrywoman", 0)), 0);
	DelayCommand(2.0, AssignCommand(oAngryWoman, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "")));
}
