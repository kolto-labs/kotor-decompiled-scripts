#include "k_inc_kas"
#include "k_inc_map_old"

void main() {
	object oKas25_starmap = GetObjectByTag("kas25_starmap", 0);
	SetGlobalBoolean("kas_ComputerDown", 1);
	SetStarMapRecievedGlobal(1);
	CreateItemOnObject("kas_starpad", GetFirstPC(), 1);
	AssignCommand(oKas25_starmap, PlaySound("pl_starmap_open"));
	AssignCommand(oKas25_starmap, UT_StarMap4RunStarMapEarly());
	ActionPauseConversation();
	DelayCommand(14.0, ActionResumeConversation());
}
