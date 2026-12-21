#include "k_inc_kor37"

void main() {
	SetTombTalkedTo(1);
	object oK37_way_freedon = GetObjectByTag("k37_way_freedon", 0);
	DelayCommand(0.5, ActionMoveToObject(oK37_way_freedon, 0, 1.0));
	SetCommandable(0, OBJECT_SELF);
}
