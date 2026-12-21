#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	int int1;
	object object1;
	int1 = 0;
	while ((int1 < 3)) {
		object1 = GetObjectByTag(("tar03_bekcs" + IntToString(int1)), 0);
		Db_PostString(((("AI FLAG - " + GetTag(object1)) + " = ") + IntToString(GetLocalBoolean(object1, SW_FLAG_AI_OFF))), 5, (5 + int1), 5.0);
		object1 = GetObjectByTag(("tar03_vulkcut" + IntToString(int1)), 0);
		Db_PostString(((("AI FLAG - " + GetTag(object1)) + " = ") + IntToString(GetLocalBoolean(object1, SW_FLAG_AI_OFF))), 5, (8 + int1), 5.0);
		(int1++);
	}
}
