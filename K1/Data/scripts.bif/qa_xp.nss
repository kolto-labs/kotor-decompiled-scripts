#include "k_inc_debug"

void main() {
	int nLevel = GetRunScriptVar();
	if (((nLevel > 1) && (nLevel < 21))) {
		int nTargetXP;
		nLevel;
		while ((nLevel > 1)) {
			nTargetXP = (nTargetXP + ((nLevel - 1) * 1000));
			(nLevel--);
		}
		Db_PostString(("XP to be granted = " + IntToString(nTargetXP)), 5, 5, 1.0);
		int nXPToGrant;
		int nIndex = 0;
		object oNPC;
		nIndex;
		while ((nIndex <= 2)) {
			oNPC = GetPartyMemberByIndex(nIndex);
			if (GetIsObjectValid(oNPC)) {
				nXPToGrant = (nTargetXP - GetXP(oNPC));
				if ((nXPToGrant > 0)) {
					GiveXPToCreature(oNPC, nXPToGrant);
				}
			}
			(nIndex++);
		}
	}
}
