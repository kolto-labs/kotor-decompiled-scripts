#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetTag(oEntering) == "outcastman041") || (GetTag(oEntering) == "outcastman042"))) {
		Db_MySpeakString(("destroying..." + GetTag(oEntering)));
		DestroyObject(oEntering, 0.0, 0, 0.0);
	}
}
