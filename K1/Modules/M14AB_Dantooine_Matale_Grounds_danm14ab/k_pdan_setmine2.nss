#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	location lLoc = GetLocation(GetObjectByTag("dan_spawn_zuulan", 0));
	location lLoc2 = GetLocation(GetObjectByTag("dan_spawn_droid1", 0));
	location lLoc3 = GetLocation(GetObjectByTag("dan_spawn_droid2", 0));
	UT_ActionPauseConversation(3.5);
	UT_RemoveComputerSpikes(1);
	CreateObject(1, "dan_cut_zuulan", lLoc, 0);
	CreateObject(1, "dan_cut_droid1", lLoc2, 0);
	CreateObject(1, "dan_cut_droid2", lLoc3, 0);
	DelayCommand(0.2, AssignCommand(oPC, PlayAnimation(15, 1.0, 3.0)));
	DelayCommand(0.8, PlaySound("gui_prompt"));
}
