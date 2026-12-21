#include "k_inc_tar"
#include "k_inc_tar_scene"

void main() {
	int nEvent = GetUserDefinedEventNumber();
	switch (nEvent) {
		case 2000:
			if ((GetGlobalNumber("tar_gana") == 30)) {
				object oGana = OBJECT_SELF;
				Db_PostString("GANA FLEEING", 5, 5, 5.0);
				TAR_SetActorForCleanup(OBJECT_SELF);
				BarkString(OBJECT_SELF, 22213);
				TAR_PlotMoveObject(GetObjectByTag("tar02_ganaext", 0), 1);
			}
			break;
	}
}
