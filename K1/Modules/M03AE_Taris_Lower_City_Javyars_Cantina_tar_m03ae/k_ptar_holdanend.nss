#include "k_inc_tar"

void main() {
	SetGlobalNumber("Tar_Dia", 88);
	SetGlobalNumber("Tar_Holdan", 20);
	TAR_MarkForCleanup(OBJECT_SELF);
	TAR_PlotMoveObject(GetObjectByTag("tar03_wpholdanzax", 0), 1);
}
