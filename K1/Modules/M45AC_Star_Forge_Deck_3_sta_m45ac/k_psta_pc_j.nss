#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oBastila = GetObjectByTag("Bastila", 0);
	object oSta_bast_pc_move0 = GetObjectByTag("sta_bast_pc_move0", 0);
	object oSta_bast_pc_jump0 = GetObjectByTag("sta_bast_pc_jump0", 0);
	object oSta_bast_pc_jump1 = GetObjectByTag("sta_bast_pc_jump1", 0);
	location lLoc = GetLocation(oSta_bast_pc_jump0);
	location lLoc2 = GetLocation(oSta_bast_pc_jump1);
	location lLoc3 = GetLocation(GetObjectByTag("sta_party_last_jump_pc1", 0));
	string string1;
	if (GetIsObjectValid(GetObjectByTag("HK47", 0))) {
		string1 = "HK47";
		RemovePartyMember(3);
	}
	else {
		if (GetIsObjectValid(GetObjectByTag("Juhani", 0))) {
			string1 = "Juhani";
			RemovePartyMember(5);
		}
		else {
			if (GetIsObjectValid(GetObjectByTag("Jolee", 0))) {
				string1 = "Jolee";
				RemovePartyMember(4);
			}
			else {
				if (GetIsObjectValid(GetObjectByTag("Cand", 0))) {
					string1 = "Cand";
					RemovePartyMember(1);
				}
				else {
					if (GetIsObjectValid(GetObjectByTag("Zaalbar", 0))) {
						string1 = "Zaalbar";
						RemovePartyMember(8);
					}
					else {
						if (GetIsObjectValid(GetObjectByTag("Mission", 0))) {
							string1 = "Mission";
							RemovePartyMember(6);
						}
						else {
							if (GetIsObjectValid(GetObjectByTag("T3M4", 0))) {
								string1 = "T3M4";
								RemovePartyMember(7);
							}
						}
					}
				}
			}
		}
	}
	UT_ActionPauseConversation(5.9);
	SetPartyLeader(0xFFFFFFFF);
	RemovePartyMember(0);
	AssignCommand(oPC, JumpToLocation(lLoc));
	AssignCommand(oBastila, ClearAllActions());
	AssignCommand(oBastila, JumpToLocation(lLoc2));
	AssignCommand(GetObjectByTag(string1, 0), JumpToLocation(lLoc3));
	DelayCommand(0.5, AssignCommand(oPC, JumpToLocation(lLoc)));
	DelayCommand(0.5, AssignCommand(oBastila, JumpToLocation(lLoc2)));
	DelayCommand(0.5, AssignCommand(GetObjectByTag(string1, 0), JumpToLocation(lLoc3)));
	DelayCommand(1.0, AssignCommand(oPC, ActionMoveToLocation(GetLocation(oSta_bast_pc_move0), 0)));
	DelayCommand(4.0, AssignCommand(oPC, SetFacing(GetFacing(oSta_bast_pc_move0))));
}
