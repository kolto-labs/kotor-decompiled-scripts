#include "k_inc_man"

void main() {

	int nIndex;
	int nReserved;
	object oNPC;

	for (nIndex; nIndex < 3; nIndex++)
		{
			oNPC = GetPartyMemberByIndex(nIndex);
			if (GetFirstPC() != oNPC)
				{
					int nIdx = UT_GetNPCCode(oNPC);
					if (nIdx != -1)
						{
							SaveNPCState(nIdx);
						}
				}

		}

	UT_StoreParty();
	DonSuits();

	if (GetTag(OBJECT_SELF) == "28d")
		{
			StartNewModule("manm28ad", ("from" + GetTag(OBJECT_SELF)));
		}
		else
			{
				StartNewModule("manm28ab", ("from" + GetTag(OBJECT_SELF)));
			}
}
