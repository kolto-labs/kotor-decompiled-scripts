#include "k_inc_utility"

void main() {
	SetGlobalNumber("TAR_TRASHTRAPON", 0);
	SetLocked(GetObjectByTag("tar05_trashdoor2", 0), 0);
	ActionMoveToObject(GetObjectByTag("tar05_wptrashdroid", 0), 0, 1.0);
}
