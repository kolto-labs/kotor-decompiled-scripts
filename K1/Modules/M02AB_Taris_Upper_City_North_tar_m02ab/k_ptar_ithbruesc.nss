#include "k_inc_tar"
#include "k_inc_tar_scene"

void main() {
	TAR_SetActorForCleanup(GetObjectByTag("Brutalized021", 0));
	AssignCommand(GetObjectByTag("Brutalized021", 0), TAR_PlotMoveObject(GetNearestObjectByTag("p_exit", OBJECT_SELF, 1), 0));
}
