#include "k_inc_generic"
#include "k_inc_fakecombat"

void main() {
	object oMand = GetObjectByTag("Mand", 0);
	FAI_DisableFakeMode(oMand, 2);
	AssignCommand(oMand, ClearAllActions());
	DelayCommand(0.1, AssignCommand(oMand, ActionJumpToObject(GetObjectByTag("wp_npc_mand_start", 0), 1)));
	object oVisasMarr = GetObjectByTag("VisasMarr", 0);
	AssignCommand(oVisasMarr, ClearAllActions());
	DelayCommand(0.1, AssignCommand(oVisasMarr, ActionJumpToObject(GetObjectByTag("wp_npc_visas_start", 0), 1)));
	DelayCommand(0.1, AssignCommand(GetFirstPC(), ActionJumpToObject(GetObjectByTag("wp_pc_start", 0), 1)));
	AddPartyMember(9, oVisasMarr);
	AddPartyMember(2, oMand);
	DelayCommand(1.0, DestroyObject(GetObjectByTag("Zuka", 0), 0.0, 0, 0.0, 0));
	SetLockOrientationInDialog(oVisasMarr, 0);
	SetLockOrientationInDialog(oMand, 0);
	DelayCommand(1.0, DestroyObject(GetObjectByTag("Zuka", 0), 0.0, 0, 0.0, 0));
}
