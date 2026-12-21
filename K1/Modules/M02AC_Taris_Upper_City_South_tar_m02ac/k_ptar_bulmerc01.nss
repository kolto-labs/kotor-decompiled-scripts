#include "k_inc_tar"
#include "k_inc_tar_scene"

void main() {
	object oTar02_wpnpcext = GetObjectByTag("tar02_wpnpcext", 0);
	object oActor = GetObjectByTag("bountyhunt022", 0);
	TAR_SetActorForCleanup(oActor);
	DelayCommand(3.0, AssignCommand(oActor, TAR_PlotMoveObject(oTar02_wpnpcext, 0)));
	oActor = GetObjectByTag("bountyhunt023", 0);
	TAR_SetActorForCleanup(OBJECT_SELF);
	TAR_SetActorForCleanup(oActor);
	DelayCommand(3.0, AssignCommand(oActor, TAR_PlotMoveObject(oTar02_wpnpcext, 0)));
	oActor = GetObjectByTag("bulliedmer021", 0);
	TAR_SetActorForCleanup(oActor);
	AssignCommand(GetObjectByTag("bulliedmer021", 0), TAR_PlotMoveObject(oTar02_wpnpcext, 0));
}
