#include "k_inc_utility"

void main() {
	SetGlobalBoolean("UNK_PTO", 1);
	if (GetGlobalBoolean("UNK_NC") == TRUE) {
		UT_MakeInsane("unk44_sithptla");
		UT_MakeInsane("unk44_sithptlb");
	}
	else {
		UT_MakeHostile1("unk44_sithptla");
		UT_MakeHostile1("unk44_sithptlb");
	}
	if (GetGlobalBoolean("UNK_SC") == TRUE) {
		UT_MakeInsane("unk44_sithptlc");
		UT_MakeInsane("unk44_sithptld");
	}
	else {
		UT_MakeHostile1("unk44_sithptlc");
		UT_MakeHostile1("unk44_sithptld");
	}
	if (GetGlobalBoolean("UNK_WG") == TRUE) {
		UT_MakeInsane("westroom");
	}
	else {
		UT_MakeHostile1("westroom");
	}
	SetGlobalBoolean("UNK_NCOMP", 0);
	SetGlobalBoolean("UNK_SCOMP", 0);
	UT_SetPlotBooleanFlag(GetObjectByTag("TempleComp2", 0), 9, 1);
	DelayCommand(0.5, ActionPlayAnimation(201, 1.0, 0.0));
	DelayCommand(0.5, UT_OverloadConduit("TempleComp2", 10.0, 1));
}
