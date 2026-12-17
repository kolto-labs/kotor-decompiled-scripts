#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oZaalbar;
	object oLev40_partyesc = GetObjectByTag("lev40_partyesc", 0);
	int int1 = 0;
	while ((int1 < 7)) {
		switch (int1) {
			case 0:
				oZaalbar = GetObjectByTag("cand", 0);
				break;
			case 1:
				oZaalbar = GetObjectByTag("jolee", 0);
				break;
			case 2:
				oZaalbar = GetObjectByTag("juhani", 0);
				break;
			case 3:
				oZaalbar = GetObjectByTag("hk47", 0);
				break;
			case 4:
				oZaalbar = GetObjectByTag("t3m4", 0);
				break;
			case 5:
				oZaalbar = GetObjectByTag("mission", 0);
				break;
			case 6:
				oZaalbar = GetObjectByTag("zaalbar", 0);
				break;
		}
		if (GetIsObjectValid(oZaalbar)) {
			Db_PostString((GetTag(oZaalbar) + " IS FLEEING"), 5, (5 + int1), 5.0);
			DelayCommand(14.0, DestroyObject(oZaalbar, 0.0, 0, 0.0));
			DelayCommand((int1 * 1.0), AssignCommand(oZaalbar, UT_PlotMoveObject(oLev40_partyesc, 1)));
		}
		(int1++);
	}
	ActionPauseConversation();
	ActionWait(9.0);
	ActionResumeConversation();
}
