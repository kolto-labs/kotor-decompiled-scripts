#include "k_inc_utility"

void main() {
	SetGlobalBoolean("MAN_SC", 1);
	UT_SetPlotBooleanFlag(GetObjectByTag("Desk2", 0), 9, 1);
	AssignCommand(GetObjectByTag("Desk2", 0), ActionPlayAnimation(201, 1.0, 0.0));
	UT_OverloadConduit("Desk2", 10.0, 1);
}
