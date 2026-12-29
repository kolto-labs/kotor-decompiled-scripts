#include "k_inc_dan"

void main() {
	int int1 = GetUserDefinedEventNumber();
	switch (int1) {
		case 10:
			DelayCommand(HoursToSeconds(1), PlotLeave("dan14aa_WP_gar_0", 1, 4, 0));
			break;
	}
}
