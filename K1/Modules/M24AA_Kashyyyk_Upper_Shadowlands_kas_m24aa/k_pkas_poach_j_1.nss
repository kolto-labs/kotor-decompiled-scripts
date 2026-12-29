#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void main() {
	if (GetPoacherPlotStateGlobal() == 0) {
		AddJournalQuestEntry("kas24_removepoachers", 10, 0);
	}
	if (GetPoacherPlotStateGlobal() == 1) {
		AddJournalQuestEntry("kas24_removepoachers", 34, 0);
	}
	if (GetPoacherPlotStateGlobal() == 2) {
		AddJournalQuestEntry("kas24_removepoachers", 37, 0);
	}
}
