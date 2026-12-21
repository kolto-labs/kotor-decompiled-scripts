#include "k_inc_dan"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 10:
			ActionForceMoveToObject(GetObjectByTag("dan13_wp_carth7", 0), 1, 1.0, 60.0);
			ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("dan13_wp_carth6", 0))));
			ActionDoCommand(SetCommandable(1, OBJECT_SELF));
			SetCommandable(0, OBJECT_SELF);
			break;
	}
}
