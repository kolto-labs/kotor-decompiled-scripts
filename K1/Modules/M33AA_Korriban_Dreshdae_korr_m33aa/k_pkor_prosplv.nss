#include "k_inc_utility"

void main() {
	object oK33_way_exit = GetObjectByTag("k33_way_exit", 0);
	ActionMoveToObject(oK33_way_exit, 0, 1.0);
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
	ActionDoCommand(SetCommandable(0, OBJECT_SELF));
}
