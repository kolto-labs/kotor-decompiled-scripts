#include "k_inc_kas"

void main() {
	if ((GetJournalEntry("kas24_removepoachers") > 0)) {
		AddJournalQuestEntry("kas24_removepoachers", 37, 0);
	}
	else {
		SetPoacherPlotStateGlobal(2);
	}
}
