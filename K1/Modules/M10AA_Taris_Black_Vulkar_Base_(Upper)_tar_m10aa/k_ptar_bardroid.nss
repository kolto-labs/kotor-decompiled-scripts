#include "k_inc_generic"

void main() {
	object oTar10_ptdrd04 = GetObjectByTag("tar10_ptdrd03", 0);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	ChangeToStandardFaction(OBJECT_SELF, 2);
	if ((GetDistanceBetween(OBJECT_SELF, GetObjectByTag("tar10_ptdrd04", 0)) < GetDistanceBetween(OBJECT_SELF, oTar10_ptdrd04))) {
		oTar10_ptdrd04 = GetObjectByTag("tar10_ptdrd04", 0);
	}
	ActionAttack(oTar10_ptdrd04, 0);
}
