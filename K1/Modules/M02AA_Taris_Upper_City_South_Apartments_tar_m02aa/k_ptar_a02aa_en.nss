#include "k_inc_utility"
#include "k_inc_debug"
#include "k_inc_tar"

void main() {
	if (!GetLoadFromSaveGame()) {
		Db_PostString("DOING CLEANUP", 5, 5, 5.0);
		TAR_CleanupDeadObjects(OBJECT_SELF);
	}
}
