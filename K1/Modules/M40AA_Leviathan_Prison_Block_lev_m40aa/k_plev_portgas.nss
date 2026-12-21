#include "k_inc_utility"

void main() {
	SetGlobalNumber("LEV_RIOTS", (GetGlobalNumber("LEV_RIOTS") | 4));
	DelayCommand(1.0, UT_GasRoom("portgas1", 10.0, 1));
	DelayCommand(1.0, UT_GasRoom("portgas2", 10.0, 1));
	DelayCommand(1.0, UT_GasRoom("portgas3", 10.0, 1));
	DelayCommand(1.0, UT_GasRoom("portgas4", 10.0, 1));
	DelayCommand(1.0, UT_GasRoom("portgas5", 10.0, 1));
	DelayCommand(1.0, UT_GasRoom("portgas6", 10.0, 1));
	ActionPauseConversation();
	ActionWait(10.0);
	ActionResumeConversation();
}
