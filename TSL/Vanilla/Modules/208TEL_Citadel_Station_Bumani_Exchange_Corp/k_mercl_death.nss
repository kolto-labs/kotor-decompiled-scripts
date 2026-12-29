#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	IncrementGlobalNumber("203TEL_Mercs_Dead", 1);
	if ((GetGlobalNumber("203TEL_Mercs_Dead") == 3)) {
		object o203_Lorso = GetObjectByTag("203_Lorso", 0);
		SetLocalBoolean(o203_Lorso, 38, 1);
		DelayCommand(1.0, AssignCommand(o203_Lorso, ClearAllActions()));
		DelayCommand(1.0, AssignCommand(o203_Lorso, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	}
}
