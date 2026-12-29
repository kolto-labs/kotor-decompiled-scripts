#include "k_inc_generic"
#include "k_inc_utility"

void sub3();

void sub3() {
	if ((!GetIsConversationActive()) && (GetStandardFaction(OBJECT_SELF) != 1)) {
		switch (Random(2)) {
			case 0:
				ActionPlayAnimation(13, 1.0, 3.0);
				break;
			default:
				string sTag = GetTag(OBJECT_SELF);
				if (sTag != "Drunk021") {
					SetFacingPoint(GetPosition(GetObjectByTag("drunk021", 0)));
				}
				else {
					SetFacingPoint(GetPosition(GetObjectByTag("drunk022", 0)));
				}
				ActionPlayAnimation(8, 1.0, 3.0);
				break;
		}
	}
	else {
		ActionWait(3.0);
	}
	ActionDoCommand(sub3());
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			sub3();
		}
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
						}
						else {
							if (int1 == 1007) {
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
										}
										else {
											if (int1 == 2000) {
												ClearAllActions();
												UT_NPC_InitConversation(GetTag(OBJECT_SELF), "tar02_drunk021", OBJECT_INVALID);
											}
											else {
												if (int1 == 3000) {
													object oTar02_wpnpcext = GetObjectByTag("tar02_wpnpcext", 0);
													SetCommandable(1, OBJECT_SELF);
													ClearAllActions();
													UT_PlotMoveObject(oTar02_wpnpcext, 1);
												}
												else {
													if (int1 == 4000) {
														sub3();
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
}
