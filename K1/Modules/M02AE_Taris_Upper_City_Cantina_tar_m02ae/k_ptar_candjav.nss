#include "k_inc_tar"
#include "k_inc_tar_scene"

void main() {
	SetGlobalNumber("TAR_CANDMEET", 1);
	TAR_SetActorForCleanup(OBJECT_SELF);
	TAR_PlotMoveObject(GetObjectByTag("tar02_swnpcext", 0), 0);
}
