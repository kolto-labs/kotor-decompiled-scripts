#include "k_inc_switch"
#include "k_inc_262"

void main() {
	int nEvent = GetUserDefinedEventNumber();
	switch (nEvent) {
		case 4001:
			{
				object oSisterDojo = GetObjectByTag("SisterDojo", 0);
				if ((!GetIsObjectValid(oSisterDojo))) {
				return;
				}
				SetLocalBoolean(oSisterDojo, 31, 0);
				object oOpponent = FinishDojoFight(0);
				AssignCommand(oOpponent, SurrenderToEnemies());
				CancelCombat(GetFirstPC());
				ChangeToStandardFaction(oOpponent, 5);
				NoClicksFor(1.2);
				FinishDojoFight(0);
			}
			break;
	}
}
