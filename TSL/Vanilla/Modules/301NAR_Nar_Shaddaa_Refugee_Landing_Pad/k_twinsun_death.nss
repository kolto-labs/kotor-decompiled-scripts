#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	object oTwinSun1 = GetObjectByTag("TwinSun1", 0);
	object oTwinSun2 = GetObjectByTag("TwinSun2", 0);
	object oAtton = GetObjectByTag("Atton", 0);
	object oTwindeadatton = GetObjectByTag("twindeadatton", 0);
	int int1 = (GetLocalNumber(oTwindeadatton, 15) + 1);
	SetLocalNumber(oTwindeadatton, 15, int1);
	AurPostString("Twin Sun Dead", 5, 5, 5.0);
	if ((int1 == 2)) {
		AurPostString("Both Twin Sun Dead", 5, 6, 5.0);
		DelayCommand(4.0, AssignCommand(oTwindeadatton, ClearAllActions()));
		DelayCommand(4.0, AssignCommand(oTwindeadatton, ActionStartConversation(oAtton, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	}
}
