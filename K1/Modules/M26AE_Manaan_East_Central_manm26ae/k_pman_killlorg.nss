#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(1);
	object oPartyMember = GetPartyMemberByIndex(2);
	object oMan_cut_soldier = GetObjectByTag("man_cut_soldier", 0);
	object oLorgal = GetObjectByTag("Lorgal", 0);
	vector struct2 = Vector(74.1193, 98.2838, 55.23);
	location location1 = Location(struct2, 270.0);
	SetGlobalNumber("K_Geno_Lorgal", 2);
	UT_ActionPauseConversation(15.0);
	DelayCommand(1.4, PlaySound("v_imp_choke"));
	DelayCommand(7.2, PlaySound("n_rodian_dead"));
	DelayCommand(9.4, PlaySound("bf_normal_metal"));
	DelayCommand(0.2, AssignCommand(oPC, ActionCastFakeSpellAtObject(9, oLorgal, 0)));
	DelayCommand(1.5, SetDialogPlaceableCamera(14));
	DelayCommand(1.4, AssignCommand(oLorgal, PlayAnimation(116, 1.0, 8.0)));
	DelayCommand(3.5, SetDialogPlaceableCamera(17));
	DelayCommand(4.0, AssignCommand(oPC, PlayAnimation(100, 1.0, 0.0)));
	if (GetIsObjectValid(oNPC)) {
		DelayCommand(4.3, AssignCommand(oNPC, PlayAnimation(100, 1.0, 0.0)));
	}
	if (GetIsObjectValid(oPartyMember)) {
		DelayCommand(4.5, AssignCommand(oPartyMember, PlayAnimation(100, 1.0, 0.0)));
	}
	DelayCommand(5.2, SetDialogPlaceableCamera(18));
	DelayCommand(5.5, AssignCommand(oMan_cut_soldier, PlayAnimation(101, 1.0, 0.0)));
	DelayCommand(3.2, AssignCommand(oMan_cut_soldier, SetFacing(GetFacing(GetObjectByTag("man_soldier_wp", 0)))));
	DelayCommand(1.5, AssignCommand(oMan_cut_soldier, ClearAllActions()));
	DelayCommand(7.0, AssignCommand(oLorgal, JumpToObject(GetObjectByTag("lorgal_jump", 0), 1)));
	DelayCommand(7.1, UT_CreateObject(64, "deadrodian", location1));
	DelayCommand(8.7, DestroyObject(oLorgal, 0.0, 0, 0.0));
	DelayCommand(7.6, AssignCommand(GetObjectByTag("deadrodian", 0), PlaySound("n_rodian_dead")));
	DelayCommand(7.7, SetDialogPlaceableCamera(15));
	DelayCommand(9.7, SignalEvent(oMan_cut_soldier, EventUserDefined(0)));
}
