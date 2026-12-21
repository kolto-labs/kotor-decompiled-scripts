#include "k_inc_tar"
#include "k_inc_tar_scene"

void main() {
	object oTar02_wpnpcext = GetObjectByTag("tar02_wpnpcext", 0);
	TAR_SetActorForCleanup(GetObjectByTag("bountyhunt022", 0));
	TAR_SetActorForCleanup(GetObjectByTag("bountyhunt023", 0));
	TAR_SetActorForCleanup(GetObjectByTag("bulliedmer021", 0));
	AssignCommand(GetObjectByTag("bountyhunt022", 0), ActionWait(6.0));
	AssignCommand(GetObjectByTag("bountyhunt022", 0), TAR_PlotMoveObject(oTar02_wpnpcext, 0));
	AssignCommand(GetObjectByTag("bountyhunt023", 0), ActionWait(6.0));
	AssignCommand(GetObjectByTag("bountyhunt023", 0), TAR_PlotMoveObject(oTar02_wpnpcext, 0));
	AssignCommand(GetObjectByTag("bulliedmer021", 0), TAR_PlotMoveObject(oTar02_wpnpcext, 0));
}
