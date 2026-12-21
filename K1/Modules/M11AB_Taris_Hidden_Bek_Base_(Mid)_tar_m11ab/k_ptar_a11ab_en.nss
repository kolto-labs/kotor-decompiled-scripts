#include "k_inc_tar"

void main() {
	TAR_CleanupDeadObjects(OBJECT_SELF);
	RevealMap(GetPosition(GetFirstPC()), 0xFFFFFFFF);
}
