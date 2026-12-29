#include "k_inc_utility"

void main() {
	SetGlobalBoolean("UNK_NCO", 1);
	UT_SetPlotBooleanFlag(GetObjectByTag("TempleComp3", 0), 9, 1);
	AssignCommand(GetObjectByTag("TempleComp3", 0), ActionPlayAnimation(201, 1.0, 0.0));
	AssignCommand(GetObjectByTag("TempleComp3", 0), UT_OverloadConduit("TempleComp3", 10.0, 1));
}
