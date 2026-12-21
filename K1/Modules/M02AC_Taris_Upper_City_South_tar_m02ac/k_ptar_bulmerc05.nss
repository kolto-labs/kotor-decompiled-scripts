#include "k_inc_tar"
#include "k_inc_tar_scene"

void main() {
	TAR_SetActorForCleanup(OBJECT_SELF);
	TAR_PlotMoveObject(GetObjectByTag("tar02_wpnpcext", 0), 1);
}
