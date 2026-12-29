#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void main() {
	object oKas23_jarak_01 = GetObjectByTag("kas23_jarak_01", 0);
	if ((GetJaarakDeadGlobal() == 1) && (GetIsObjectValid(oKas23_jarak_01) == TRUE)) {
		DestroyObject(oKas23_jarak_01, 0.0, 0, 0.0);
	}
}
