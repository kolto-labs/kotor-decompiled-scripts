#include "k_inc_utility"

void main() {
	UT_SetPlotBooleanFlag(OBJECT_SELF, 9, 1);
	DelayCommand(1.5, ShowPartySelectionGUI("k_pebn_swoop", 0xFFFFFFFF, 0xFFFFFFFF));
}
