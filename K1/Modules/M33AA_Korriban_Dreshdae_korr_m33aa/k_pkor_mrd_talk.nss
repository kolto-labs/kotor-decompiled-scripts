#include "k_inc_utility"

void main() {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	object oKor33b_murdered = GetObjectByTag("kor33b_murdered", 0);
	object oK33b_trg_initmrd = GetObjectByTag("k33b_trg_initmrd", 0);
	UT_SetTalkedToBooleanFlag(oKor33b_murdered, 1);
	UT_SetPlotBooleanFlag(oK33b_trg_initmrd, SW_PLOT_BOOLEAN_01, 1);
}
