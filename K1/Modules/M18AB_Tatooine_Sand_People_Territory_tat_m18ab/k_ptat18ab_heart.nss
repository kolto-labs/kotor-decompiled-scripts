void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oTat18_tuskanfac = GetObjectByTag("tat18_tuskanfac", 0);
	int int1 = 0;
	int int2 = 0;
	int int3 = 0;
	if (((GetTag(oNPC) == "HK47") || (GetTag(oNPC) == "T3M4")) || (GetTag(GetItemInSlot(1, oNPC)) == "tat17_sandperdis")) {
		int1 = 1;
	}
	if ((((GetTag(oMember) == "HK47") || (GetTag(oMember) == "T3M4")) || (GetTag(GetItemInSlot(1, oMember)) == "tat17_sandperdis")) || (GetIsObjectValid(oMember) == FALSE)) {
		int2 = 1;
	}
	if ((((GetTag(oMember2) == "HK47") || (GetTag(oMember2) == "T3M4")) || (GetTag(GetItemInSlot(1, oMember2)) == "tat17_sandperdis")) || (GetIsObjectValid(oMember2) == FALSE)) {
		int3 = 1;
	}
	if ((GetGlobalBoolean("tat_TuskenSuit") == FALSE) && (GetGlobalBoolean("tat_TuskenMad") == FALSE)) {
		if (((int1 == 1) && (int2 == 1)) && (int3 == 1)) {
			AdjustReputation(oNPC, oTat18_tuskanfac, 50);
			SetGlobalBoolean("tat_TuskenSuit", 1);
		}
	}
	else {
		if ((((int1 == 0) || (int2 == 0)) || (int3 == 0)) || (GetGlobalBoolean("tat_TuskenMad") == TRUE)) {
			AdjustReputation(oNPC, oTat18_tuskanfac, (-50));
			SetGlobalBoolean("tat_TuskenSuit", 0);
		}
	}
}
