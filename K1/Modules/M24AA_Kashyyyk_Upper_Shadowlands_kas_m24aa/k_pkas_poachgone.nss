#include "k_inc_kas"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetPoachersRunoffLocal(GetArea(OBJECT_SELF)) == 1) && (((GetTag(oEntering) == "kas24_pgener_01") || (GetTag(oEntering) == "kas24_poffice_01")) || (GetTag(oEntering) == "kas24_wraid")))) {
		DestroyObject(oEntering, 0.0, 1, 0.0);
	}
}
