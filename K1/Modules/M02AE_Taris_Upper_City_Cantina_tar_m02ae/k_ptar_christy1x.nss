#include "k_inc_tar"

void main() {
	SetGlobalNumber("Tar_Christya", 1);
	TakeGoldFromCreature(20, GetPCSpeaker(), 0);
	if (GetIsObjectValid(GetObjectByTag("Noble021", 0))) {
		Db_PostString("MOVING TO NOBLE", 5, 5, 5.0);
	}
	TAR_PlotMoveObject(GetObjectByTag("Noble021", 0), 0);
}
