#include "k_inc_tat"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetTuskenAmbushLocal() == 1) && (GetIsPC(oEntering) == 1))) {
		SetTuskenAmbushLocal(0);
	}
}
