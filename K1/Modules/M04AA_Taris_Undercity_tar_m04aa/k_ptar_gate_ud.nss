#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 2000:
			ClearAllActions();
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			SetLocked(OBJECT_SELF, 0);
			ActionOpenDoor(OBJECT_SELF);
			break;
	}
}
