#include "k_inc_dan"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 10:
			PlotLeave("dan14aa_wp_elise", 1, 6, 1);
			break;
		case 20:
			PlotLeave("dan14aa_wp_elise", 7, 7, 1);
			break;
		case 30:
			DelayCommand(0.5, ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", ""));
			break;
	}
 }
