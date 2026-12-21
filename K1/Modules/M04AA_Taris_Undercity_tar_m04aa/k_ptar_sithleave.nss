#include "k_inc_utility"

void main() {
	object oTar04_hendarstop = GetObjectByTag("tar04_hendarstop", 0);
	AssignCommand(GetObjectByTag("tar04_sithcomm0", 0), UT_PlotMoveObject(oTar04_hendarstop, 0));
	DelayCommand(24.0, DestroyObject(GetObjectByTag("tar04_sithcomm0", 0), 0.0, 0, 0.0));
	AssignCommand(GetObjectByTag("tar04_sithtrooper0", 0), UT_PlotMoveObject(oTar04_hendarstop, 0));
	DelayCommand(24.0, DestroyObject(GetObjectByTag("tar04_sithtrooper0", 0), 0.0, 0, 0.0));
	AssignCommand(GetObjectByTag("tar04_sithtrooper0", 1), UT_PlotMoveObject(oTar04_hendarstop, 0));
	DelayCommand(24.0, DestroyObject(GetObjectByTag("tar04_sithtrooper0", 1), 0.0, 0, 0.0));
}
