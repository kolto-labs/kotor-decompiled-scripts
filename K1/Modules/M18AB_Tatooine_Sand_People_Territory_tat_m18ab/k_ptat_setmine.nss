#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oVornsdroid = GetObjectByTag("vornsdroid", 0);
	float fFacing = GetFacing(oVornsdroid);
	vector vPosition = GetPosition(oVornsdroid);
	location location1 = Location(vPosition, fFacing);
	location location3 = GetLocation(GetObjectByTag("wp_vorndroidspawn", 0));
	UT_ActionPauseConversation(3.5);
	DelayCommand(0.2, AssignCommand(oPC, PlayAnimation(15, 1.0, 3.0)));
	DelayCommand(3.0, PlaySound("gui_minearm"));
	DestroyObject(oVornsdroid, 0.0, 0, 0.0);
	DelayCommand(0.1, UT_CreateObject(1, "vornsdroid2", location1));
	if ((GetGlobalBoolean("Tat_VornDroid_Mess") != 1)) {
		DelayCommand(0.2, SignalEvent(GetObjectByTag("vornsdroid2", 0), EventUserDefined(44)));
	}
	SetGlobalNumber("K_Geno_Vorn", 2);
}
