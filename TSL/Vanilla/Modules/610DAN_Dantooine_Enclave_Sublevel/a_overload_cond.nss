#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	ActionWait(IntToFloat(nParam1));
	ActionDoCommand(UT_OverloadConduit("comp_cond", 10.0, 1));
	AurPostString("overloading comp_cond", 5, 5, 5.0);
	ActionWait(1.0);
	ActionDoCommand(UT_OverloadConduit("conductor1", 10.0, 1));
	ActionWait(0.5);
	ActionDoCommand(UT_OverloadConduit("conductor2", 10.0, 1));
	ActionWait(0.5);
	ActionDoCommand(UT_OverloadConduit("conductor3", 10.0, 1));
	object oDoor_conductor2 = GetObjectByTag("door_conductor2", 0);
	DelayCommand((IntToFloat(nParam1) + 2.0), AssignCommand(oDoor_conductor2, ActionUnlockObject(oDoor_conductor2)));
	DelayCommand((IntToFloat(nParam1) + 2.0), AssignCommand(oDoor_conductor2, ActionOpenDoor(oDoor_conductor2)));
	ActionDoCommand(UT_OverloadConduit("comp_cond", 10.0, 1));
	ActionDoCommand(DestroyObject(GetObjectByTag("comp_cond", 0), 1.0, 1, 0.0, 0));
}
