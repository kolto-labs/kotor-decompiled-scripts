#include "k_inc_tar"
#include "k_inc_tar_scene"

void main() {
	SetGlobalNumber("Tar_Christya", 2);
	TAR_SetActorForCleanup(OBJECT_SELF);
	TAR_SetActorForCleanup(GetObjectByTag("noble021", 0));
	TAR_PlotMoveObject(GetObjectByTag("tar02_swnpcext", 0), 0);
	AssignCommand(GetObjectByTag("noble021", 0), TAR_PlotMoveObject(GetObjectByTag("tar02_swnpcext", 0), 0));
}
