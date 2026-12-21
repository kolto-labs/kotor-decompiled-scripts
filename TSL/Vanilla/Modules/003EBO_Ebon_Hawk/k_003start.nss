#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_hawk"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering == GetFirstPC())) {
		if ((!GetLocalBoolean(OBJECT_SELF, 29))) {
			AurPostString("SettingBackground from Trigger", 5, 21, 10.0);
			SetLocalBoolean(OBJECT_SELF, 29, 1);
			SetGlobalNumber("003EBO_BACKGROUND", 8);
			SetGlobalNumber("003EBO_RETURN_DEST", 8);
			SetBackground();
		}
	}
}
