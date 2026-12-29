#include "k_inc_utility"

void main() {
	object oK36_WAY_K35 = GetObjectByTag("K36_WAY_K35", 0);
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
	ActionMoveToObject(oK36_WAY_K35, 1, 1.0);
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
	SetCommandable(0, OBJECT_SELF);
}
