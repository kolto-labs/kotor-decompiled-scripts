#include "k_inc_dan"

void main() {
	int nUser = GetUserDefinedEventNumber();
	float float1 = 4.0;
	object object1 = OBJECT_SELF;
	switch (nUser) {
		case 100:
			DelayCommand(float1, SignalEvent(object1, EventUserDefined(110)));
			break;
		case 110:
			StartDroid("a", 2);
			StartDroid("b", 2);
			DelayCommand(float1, SignalEvent(object1, EventUserDefined(120)));
			break;
		case 120:
			{
				object oMan14aa_door01 = GetObjectByTag("man14aa_door01", 0);
				AssignCommand(oMan14aa_door01, ActionOpenDoor(oMan14aa_door01));
				object oDanm14aa_WP_alhan_02 = GetObjectByTag("danm14aa_WP_alhan_02", 0);
				object oDan14_ahlan = CreateObject(1, "dan14_ahlan", GetLocation(GetObjectByTag("danm14aa_WP_alhan_01", 0)), 0);
				AssignCommand(oDan14_ahlan, ActionMoveToObject(oDanm14aa_WP_alhan_02, 0, 1.0));
			}
			break;
	}
}
