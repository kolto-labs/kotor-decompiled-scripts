#include "k_inc_dan_early"

void main() {
	object oDan14ad_drd01 = GetObjectByTag("dan14ad_drd01", 0);
	object oDan14ad_drd02 = GetObjectByTag("dan14ad_drd02", 0);
	object oDan14ad_drd03 = GetObjectByTag("dan14ad_drd03", 0);
	object oDan14ad_drd04 = GetObjectByTag("dan14ad_drd04", 0);
	ChangeToStandardFaction(oDan14ad_drd01, 1);
	ChangeToStandardFaction(oDan14ad_drd02, 1);
	ChangeToStandardFaction(oDan14ad_drd03, 3);
	ChangeToStandardFaction(oDan14ad_drd04, 3);
	AssignCommand(oDan14ad_drd01, GN_DetermineCombatRound(OBJECT_INVALID));
	AssignCommand(oDan14ad_drd02, GN_DetermineCombatRound(OBJECT_INVALID));
	AssignCommand(oDan14ad_drd03, GN_DetermineCombatRound(OBJECT_INVALID));
	AssignCommand(oDan14ad_drd04, GN_DetermineCombatRound(OBJECT_INVALID));
}
