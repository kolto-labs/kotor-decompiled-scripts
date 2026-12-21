#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	AurPostString("Twin Sun Dead", 5, 5, 5.0);
	IncrementGlobalNumber("306_DEAD_TWIN_SUNS", 1);
	if ((GetGlobalNumber("306_DEAD_TWIN_SUNS") >= 2)) {
		AurPostString("k_twinsun_death: UNLOCKING CANTINA DOOR", 5, 7, 5.0);
		object oCantinaDoor = GetObjectByTag("CantinaDoor", 0);
		SetLocked(oCantinaDoor, 0);
		AssignCommand(oCantinaDoor, ActionOpenDoor(oCantinaDoor));
		AurPostString("k_twinsun_death: Both Twin Sun Dead", 5, 6, 5.0);
		object oAtton = GetObjectByTag("Atton", 0);
		object oTwindeadatton = GetObjectByTag("twindeadatton", 0);
		AssignCommand(oTwindeadatton, ClearAllActions());
		AssignCommand(oTwindeadatton, ActionWait(3.0));
		AssignCommand(oTwindeadatton, ActionStartConversation(oAtton, "twindead", 0, 0, 1, "", "", "", "", "", "", 0, (-1), (-1), 1));
	}
}
