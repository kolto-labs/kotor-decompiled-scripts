#include "k_inc_debug"

void main()
{
	int nLevel = GetRunScriptVar();
	if (nLevel > 1 && nLevel < 21)
	{
		int nXP;
		for (nLevel; nLevel > 1; nLevel--)
		{
			nXP = nXP + ((nLevel - 1) * 1000);
		}
		Db_PostString("XP to be granted = " + IntToString(nXP), 5, 5, 1.0);
		int nGrant;
		int nIdx = 0;
		object oNPC;
		for (nIdx; nIdx <= 2; nIdx++)
		{
			oNPC = GetPartyMemberByIndex(nIdx);
			if (GetIsObjectValid(oNPC))
			{
				nGrant = nXP - GetXP(oNPC);
				if (nGrant > 0)
				{
					GiveXPToCreature(oNPC, nGrant);
				}
			}
		}
	}
}
