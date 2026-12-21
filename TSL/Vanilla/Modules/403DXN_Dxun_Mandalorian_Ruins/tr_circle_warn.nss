#include "k_inc_circle"

void main() {
	object oEntering = GetEnteringObject();
	object oOpponent;
	if ((!GetIsPartyLeader(oEntering))) {
		return;
	}
	object oNpc_mandy_sarge = GetObjectByTag("npc_mandy_sarge", 0);
	if (GetLocalBoolean(oNpc_mandy_sarge, 50)) {
		SetLocalBoolean(oNpc_mandy_sarge, 40, 1);
		oOpponent = CircleCommon(0);
		AurPostString(("Circle Common returned: " + GetTag(oOpponent)), 5, 5, 5.0);
		AssignCommand(oOpponent, SurrenderToEnemies());
		CancelCombat(GetFirstPC());
		ChangeToStandardFaction(oOpponent, 5);
		NoClicksFor(1.2);
		AssignCommand(oNpc_mandy_sarge, ActionStartConversation(oEntering, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}
