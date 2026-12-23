#include "k_inc_kas"

void main() {
	SetPoachersDeadGlobal((GetPoachersDeadGlobal() + 1));
	DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
}
