void RestoreParty() {
	int nIndex;
	effect efResurrect = EffectResurrection(100);
	effect efHeal;
	object oNPC;
	nIndex = 0;
	while ((nIndex < 3)) {
		oNPC = GetPartyMemberByIndex(nIndex);
		if (GetIsObjectValid(oNPC)) {
			if ((GetCurrentHitPoints(oNPC) <= 0)) {
				ApplyEffectToObject(0, efResurrect, oNPC, 0.0);
			}
			else {
				efHeal = EffectHeal(GetMaxHitPoints(oNPC));
				ApplyEffectToObject(0, efHeal, oNPC, 0.0);
			}
		}
		(nIndex++);
	}
}

void main() {
	if ((GetEnteringObject() == GetPartyLeader())) {
		int bCanBoard;
		object oDrdtank = GetObjectByTag("drdtank", 0);
		if (GetIsObjectValid(oDrdtank)) {
			if ((GetStandardFaction(oDrdtank) == 1)) {
				bCanBoard = 0;
			}
			else {
				bCanBoard = 1;
			}
		}
		else {
			bCanBoard = 1;
		}
		object oTelosShuttle = GetObjectByTag("TelosShuttle", 0);
		if ((GetIsObjectValid(oTelosShuttle) && bCanBoard)) {
			RestoreParty();
			AssignCommand(oTelosShuttle, ClearAllActions());
			AssignCommand(GetFirstPC(), ClearAllActions());
			AssignCommand(GetFirstPC(), ActionStartConversation(GetFirstPC(), "shuttle", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
		else {
			BarkString(OBJECT_INVALID, 132470);
		}
	}
}
