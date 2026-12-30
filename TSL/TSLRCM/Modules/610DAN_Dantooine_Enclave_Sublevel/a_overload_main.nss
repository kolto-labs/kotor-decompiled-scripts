#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	ActionWait(IntToFloat(nParam1));
	ActionDoCommand(UT_OverloadConduit("comp_main", 8.0, 1));
	ActionWait(1.0);
	ActionDoCommand(UT_OverloadConduit("cond1_1", 8.0, 1));
	ActionWait(0.5);
	ActionDoCommand(UT_OverloadConduit("cond1_2", 8.0, 1));
	ActionWait(0.5);
	ActionDoCommand(UT_OverloadConduit("cond2_1", 8.0, 1));
	ActionWait(0.5);
	ActionDoCommand(UT_OverloadConduit("cond2_2", 8.0, 1));
	ActionWait(1.0);
	ActionDoCommand(UT_OverloadConduit("cond3_1", 8.0, 1));
	ActionDoCommand(UT_OverloadConduit("cond3_2", 8.0, 1));
	ActionWait(1.0);
	ActionDoCommand(UT_OverloadConduit("cond4_1", 8.0, 1));
	ActionWait(0.5);
	ActionDoCommand(UT_OverloadConduit("cond4_2", 8.0, 1));
	ActionWait(0.5);
	ActionDoCommand(UT_OverloadConduit("cond5_1", 8.0, 1));
	ActionDoCommand(UT_OverloadConduit("cond5_2", 8.0, 1));
	ActionWait(1.0);
	ActionDoCommand(UT_OverloadConduit("cond6_1", 10.0, 1));
	ActionDoCommand(UT_OverloadConduit("cond6_2", 10.0, 1));
	ActionWait(0.5);
	ActionDoCommand(UT_OverloadConduit("cond7_2", 10.0, 1));
	ActionWait(0.5);
	ActionDoCommand(UT_OverloadConduit("cond7_1", 10.0, 1));
	ActionDoCommand(UT_OverloadConduit("comp_main", 8.0, 1));
	ActionDoCommand(DestroyObject(GetObjectByTag("comp_main", 0), 1.0, 1, 0.0, 0));
}
