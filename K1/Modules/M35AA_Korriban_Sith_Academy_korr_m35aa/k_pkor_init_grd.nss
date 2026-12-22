#include "k_inc_kor35"

void main() {

	object oPC = GetPartyMemberByIndex(0);
	object oSith1 = GetObjectByTag("kor35_sithgrdfix", 0);
	object oSith2 = GetObjectByTag("kor35_sithgrdfx2", 0);

	if (GetEnteringObject() == oPC && GetEncounterState() == FALSE && (!GetIsDead(oSith1) && GetIsObjectValid(oSith1)) || (!GetIsDead(oSith2) && GetIsObjectValid(oSith2)))
		{
			SetEncounterState(TRUE);

			event eUser = EventUserDefined(135);

			SignalEvent(oSith1, eUser);
			SignalEvent(oSith2, eUser);
		}
}
