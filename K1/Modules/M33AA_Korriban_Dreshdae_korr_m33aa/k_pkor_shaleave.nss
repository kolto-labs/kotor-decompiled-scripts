#include "k_inc_debug"
#include "k_inc_utility"

// Prototypes

void sub1();

void sub1() {
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 1, 0.0));
	SetCommandable(0, OBJECT_SELF);
}

void main() {
	sub1();
	Db_PostString("Shaardan destroyed", 10, 10, 5.0);
}
