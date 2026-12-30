#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_fab"

void main() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	object object1;
	object object2;
	string string1;
	switch (nParam1) {
		case 0:
			object2 = GetObjectByTag(("wp_1st_jedi" + IntToString(nParam2)), 0);
			object1 = GetObjectByTag(("g_jedi" + IntToString(nParam2)), 0);
			AssignCommand(object1, ActionMoveToObject(object2, 0, 1.0));
			FAB_Face(object1, OBJECT_INVALID);
			DelayCommand(2.5, AssignCommand(object1, ClearAllActions()));
			DelayCommand(2.5, FAB_Face(object1, OBJECT_INVALID));
			break;
		case 1:
			SetGlobalNumber("711KOR_Vision_Track", 1);
			if (!IsDarkHigh()) {
				SetMinOneHP(GetFirstPC(), 1);
			}
			break;
	}
}
