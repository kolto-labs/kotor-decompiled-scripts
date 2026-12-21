#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
	}
	else {
		if ((nUser == 1002)) {
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
						}
						else {
							if ((nUser == 1007)) {
							}
							else {
								if ((nUser == 1008)) {
								}
								else {
									if ((nUser == 1009)) {
									}
									else {
										if ((nUser == 1010)) {
										}
										else {
											if (nUser = 2000) {
												if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
													Db_PostString("RUN AWAY!", 5, 5, 5.0);
													UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
													ActionPlayAnimation(18, 1.0, 5.0);
													ActionDoCommand(SignalEvent(OBJECT_SELF, EventUserDefined(2000)));
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}
