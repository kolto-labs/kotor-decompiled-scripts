#include "k_inc_utility"

void main() {
	UT_SetPlotBooleanFlag(OBJECT_SELF, 4, 1);
	DestroyObject(GetObjectByTag("g_head", 0), 0.0, 0, 0.0);
	SetGlobalFadeIn(0.5, 0.5, 0.0, 0.0, 0.0);
	DelayCommand(0.5, DestroyObject(OBJECT_SELF, 0.0, 1, 0.0));
}
