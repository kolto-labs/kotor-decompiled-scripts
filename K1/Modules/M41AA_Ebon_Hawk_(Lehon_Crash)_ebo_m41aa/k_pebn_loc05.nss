#include "k_inc_flag_early"

void main() {
	UT_SetPlotBooleanFlag(OBJECT_SELF, 5, 1);
	DelayCommand(1.5, ShowPartySelectionGUI("k_pebn_swoop"));
}
