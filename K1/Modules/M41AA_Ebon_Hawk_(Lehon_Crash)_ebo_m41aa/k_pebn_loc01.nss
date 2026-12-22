#include "k_inc_plot_old"

void main() {
	UT_SetPlotBooleanFlag(OBJECT_SELF, 1, TRUE);
	DelayCommand(1.5, ShowPartySelectionGUI("k_pebn_swoop"));
}
