#include "k_inc_utility"

void main() {

	int nEvent = GetUserDefinedEventNumber();
	int nCnt;
	object oNearest;

	switch (nEvent)
		{
			case 2000:
				nCnt = 1;
				oNearest = GetNearestCreature(CREATURE_TYPE_REPUTATION, REPUTATION_TYPE_ENEMY, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);

				while (GetIsObjectValid(oNearest) && GetDistanceBetween(OBJECT_SELF, oNearest) < 15.0)
					{
						DestroyObject(oNearest);
						nCnt++;

						oNearest = GetNearestCreature(CREATURE_TYPE_REPUTATION, REPUTATION_TYPE_ENEMY, OBJECT_SELF, nCnt, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
					}
		}
}
