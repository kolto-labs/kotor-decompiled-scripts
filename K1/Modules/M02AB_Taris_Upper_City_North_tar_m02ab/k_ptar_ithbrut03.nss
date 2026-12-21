#include "k_inc_tar"
#include "k_inc_tar_scene"

void main() {
	Db_PostString("RUN AWAY!!!", 5, 5, 1.0);
	TAR_SetActorForCleanup(GetObjectByTag("racistchil021", 0));
	TAR_SetActorForCleanup(GetObjectByTag("racistchil022", 0));
	AssignCommand(GetObjectByTag("racistchil021", 0), TAR_PlotMoveObject(GetNearestObjectByTag("p_exit", OBJECT_SELF, 1), 1));
	AssignCommand(GetObjectByTag("racistchil022", 0), TAR_PlotMoveObject(GetNearestObjectByTag("p_exit", OBJECT_SELF, 1), 1));
}
