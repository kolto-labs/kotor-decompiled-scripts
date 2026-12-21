#include "k_inc_dan"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 10:
			ActionForceMoveToObject(GetObjectByTag("dan13_wp_bastila8", 0), 1, 1.0, 60.0);
			ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("dan13_WP_council", 0))));
			ActionDoCommand(SetCommandable(1, OBJECT_SELF));
			SetCommandable(0, OBJECT_SELF);
			break;
		case 30:
			ActionForceMoveToObject(GetObjectByTag("dan13_wp_ahlan6", 0), 1, 1.0, 30.0);
			PlotMove("dan13_wp_bastila", 4, 8, 1);
	}
}
