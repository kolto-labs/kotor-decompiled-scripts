#include "k_inc_tar"
#include "k_inc_tar_scene"

void main() {
	object oMarl = OBJECT_SELF;
	TAR_SetActorForCleanup(OBJECT_SELF);
	DelayCommand(12.0, DestroyObject(oMarl, 0.0, 0, 0.0));
	TAR_PlotMoveObject(GetObjectByTag("tar02_swnpcext", 0), 0);
}
