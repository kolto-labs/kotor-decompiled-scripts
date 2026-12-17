#include "k_inc_utility"

void main() {
	SetGlobalNumber("LEV_RIOTS", (GetGlobalNumber("LEV_RIOTS") | 8));
	DelayCommand(1.0, UT_GasRoom("stargas1", 10.0, 1));
	DelayCommand(1.0, UT_GasRoom("stargas2", 10.0, 1));
	DelayCommand(1.0, UT_GasRoom("stargas3", 10.0, 1));
	DelayCommand(1.0, UT_GasRoom("stargas4", 10.0, 1));
	DelayCommand(1.0, UT_GasRoom("stargas5", 10.0, 1));
	DelayCommand(1.0, UT_GasRoom("stargas6", 10.0, 1));
	ActionPauseConversation();
	ActionWait(10.0);
	ActionResumeConversation();
}
