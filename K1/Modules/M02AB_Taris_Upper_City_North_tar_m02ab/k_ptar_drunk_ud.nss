#include "k_inc_generic"
#include "k_inc_tar"

void PlayDrunkIdle() {
	if (((!GetIsConversationActive()) && (GetStandardFaction(OBJECT_SELF) != 1))) {
		switch (Random(2)) {
			case 0:
				ActionPlayAnimation(13, 1.0, 3.0);
				break;
			default:
				string sDrunkTag = GetTag(OBJECT_SELF);
				if ((sDrunkTag != "Drunk021")) {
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
	ActionDoCommand(PlayDrunkIdle());
}

void main() {
	int nEvent = GetUserDefinedEventNumber();
	if ((nEvent == 1001)) {
		if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			PlayDrunkIdle();
		}
	}
	else {
		if ((nEvent == 1002)) {
		}
		else {
			if ((nEvent == 1003)) {
			}
			else {
				if ((nEvent == 1004)) {
				}
				else {
					if ((nEvent == 1005)) {
					}
					else {
						if ((nEvent == 1006)) {
						}
						else {
							if ((nEvent == 1007)) {
							}
							else {
								if ((nEvent == 1008)) {
								}
								else {
									if ((nEvent == 1009)) {
									}
									else {
										if ((nEvent == 1010)) {
										}
										else {
											if ((nEvent == 2000)) {
												ClearAllActions();
												UT_NPC_InitConversation(GetTag(OBJECT_SELF), "tar02_drunk021", OBJECT_INVALID);
											}
											else {
												if ((nEvent == 3000)) {
													object oTar02_wpnpcext = GetObjectByTag("tar02_wpnpcext", 0);
													SetCommandable(1, OBJECT_SELF);
													ClearAllActions();
													TAR_PlotMoveObject(oTar02_wpnpcext, 1);
												}
												else {
													if ((nEvent == 4000)) {
														PlayDrunkIdle();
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
