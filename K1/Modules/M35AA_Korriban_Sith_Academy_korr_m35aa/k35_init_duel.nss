#include "k_inc_kor35"

void main() {

	object oPC = GetPartyMemberByIndex(0);

	if (GetEnteringObject() == oPC && GetEncounterState() == FALSE)
		{
			SetEncounterState(TRUE);

			object oSith = GetObjectByTag("kor35_sithduel", 0);
			object oCaptive = GetObjectByTag("kor35_captive9", 0);

			ChangeToStandardFaction(oSith, STANDARD_FACTION_FRIENDLY_1);
			ChangeToStandardFaction(oCaptive, STANDARD_FACTION_FRIENDLY_2);

			event eUser = EventUserDefined(135);

			SignalEvent(oSith, eUser);
		}
}
