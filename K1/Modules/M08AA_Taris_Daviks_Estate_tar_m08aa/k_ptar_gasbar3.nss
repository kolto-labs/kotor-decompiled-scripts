#include "k_inc_utility"

void main() {
	float float1 = 1.5;
	int int1;
	SetGlobalNumber("TAR_DAVGAS", (GetGlobalNumber("TAR_DAVGAS") | 8));
	int1 = 0;
	while ((int1 < 4)) {
		DelayCommand(float1, UT_GasRoom(("tar08_wpgas3_" + IntToString(int1)), 10.0, 1));
		(int1++);
	}
	ActionPauseConversation();
	ActionWait(8.0);
	ActionResumeConversation();
}
