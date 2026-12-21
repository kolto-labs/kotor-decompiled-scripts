#include "k_inc_utility"

void main() {
	object oTar05_sithext = GetObjectByTag("tar05_sithext", 0);
	UT_PlotMoveObject(oTar05_sithext, 0);
	DelayCommand(6.0, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
	AssignCommand(GetObjectByTag("tar05_sithtrooper", 0), UT_PlotMoveObject(oTar05_sithext, 0));
	DelayCommand(6.0, DestroyObject(GetObjectByTag("tar05_sithtrooper", 0), 0.0, 0, 0.0));
	AssignCommand(GetObjectByTag("tar05_sithtrooper", 1), UT_PlotMoveObject(oTar05_sithext, 0));
	DelayCommand(6.0, DestroyObject(GetObjectByTag("tar05_sithtrooper", 1), 0.0, 0, 0.0));
}
