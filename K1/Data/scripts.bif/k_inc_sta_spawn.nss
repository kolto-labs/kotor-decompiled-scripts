// Reconstructed shared Star Forge spawner helper. The original include name is unknown.

#include "k_inc_utility"

int MookCount() {
	int nCount = 0;
	object oMook = GetFirstObjectInArea(OBJECT_SELF, OBJECT_TYPE_CREATURE);

	while (GetIsObjectValid(oMook))
		{
			if ((GetStandardFaction(oMook) == STANDARD_FACTION_HOSTILE_1 || GetStandardFaction(oMook) == STANDARD_FACTION_HOSTILE_2) && !GetIsDead(oMook) && GetRacialType(oMook) != RACIAL_TYPE_DROID)
				{
					nCount = nCount + 1;
				}

			oMook = GetNextObjectInArea(OBJECT_SELF, OBJECT_TYPE_CREATURE);
		}

	return nCount;
}
