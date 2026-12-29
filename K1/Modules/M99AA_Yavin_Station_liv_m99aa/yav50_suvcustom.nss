#include "k_inc_debug"
#include "k_inc_generic"
#include "k_inc_utility"

void sub3();

void sub3() {
	int int1;
	Db_PostString("Check for dead tranny", 5, 5, 5.0);
	int1 = ((((GetIsObjectValid(GetObjectByTag("yav47_trand01", 0)) == FALSE) && (GetIsObjectValid(GetObjectByTag("yav47_trand02", 0)) == FALSE)) && (GetIsObjectValid(GetObjectByTag("yav47_trand03", 0)) == FALSE)) && (GetIsObjectValid(GetObjectByTag("yav47_trand04", 0)) == FALSE));
	if (int1) {
		Db_PostString("second event ran", 5, 6, 5.0);
		ClearAllActions();
		ActionPlayAnimation(103, 1.0, 0.0);
		GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0);
		ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0);
	}
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if (GetGlobalBoolean("YAV_SUVAMH") == FALSE) {
			SetGlobalBoolean("YAV_SUVAMH", 1);
			int nRandom = d4(1);
			if (nRandom == 1) {
				if (GetGlobalBoolean("YAV_SUVAMZ") == FALSE) {
					SetGlobalBoolean("YAV_SUVAMZ", 1);
				}
				else {
					SetGlobalBoolean("YAV_SUVAMZ", 0);
				}
				int int7 = d3(1);
				if (int7 == 1) {
					SignalEvent(OBJECT_SELF, EventUserDefined(2003));
				}
				else {
					if (int7 == 2) {
						SignalEvent(OBJECT_SELF, EventUserDefined(2004));
					}
					else {
						SignalEvent(OBJECT_SELF, EventUserDefined(2005));
					}
				}
			}
			else {
				if (nRandom == 2) {
					SignalEvent(OBJECT_SELF, EventUserDefined(2003));
				}
				else {
					if (nRandom == 3) {
						SignalEvent(OBJECT_SELF, EventUserDefined(2004));
					}
					else {
						if (nRandom == 4) {
							SignalEvent(OBJECT_SELF, EventUserDefined(2005));
						}
						else {
							SignalEvent(OBJECT_SELF, EventUserDefined(2006));
						}
					}
				}
			}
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
					SetGlobalBoolean("YAV_SUVAMH", 1);
					ClearAllActions();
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
											if (int1 == 1011) {
												SetGlobalBoolean("YAV_SUVAMH", 0);
											}
											else {
												if (int1 == 2001) {
													Db_PostString("first event ran", 5, 5, 5.0);
													ClearAllActions();
													GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
													ActionMoveToObject(GetObjectByTag("WP_01_04", 0), 1, 1.0);
													DelayCommand(3.0, ActionPlayAnimation(18, 1.0, (-1.0)));
													SetGlobalBoolean("YAV_SUVAMH", 1);
												}
												else {
													if (int1 == 2002) {
														DelayCommand(3.0, sub3());
													}
													else {
														if (int1 == 2003) {
															if (GetGlobalBoolean("YAV_SUVAMZ") == FALSE) {
																ActionMoveToObject(GetObjectByTag("suvamwp101", 0), 0, 0.1);
																ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("suvamwp101f", 0))));
															}
															else {
																ActionMoveToObject(GetObjectByTag("suvamwp201", 0), 0, 0.1);
																ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("suvamwp201f", 0))));
															}
															ActionDoCommand(SignalEvent(OBJECT_SELF, EventUserDefined(2006)));
														}
														else {
															if (int1 == 2004) {
																if (GetGlobalBoolean("YAV_SUVAMZ") == FALSE) {
																	ActionMoveToObject(GetObjectByTag("suvamwp102", 0), 0, 0.1);
																	ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("suvamwp102f", 0))));
																}
																else {
																	ActionMoveToObject(GetObjectByTag("suvamwp202", 0), 0, 0.1);
																	ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("suvamwp202f", 0))));
																}
																ActionDoCommand(SignalEvent(OBJECT_SELF, EventUserDefined(2006)));
															}
															else {
																if (int1 == 2005) {
																	if (GetGlobalBoolean("YAV_SUVAMZ") == FALSE) {
																		ActionMoveToObject(GetObjectByTag("suvamwp103", 0), 0, 0.1);
																		ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("suvamwp103f", 0))));
																	}
																	else {
																		ActionMoveToObject(GetObjectByTag("suvamwp203", 0), 0, 0.1);
																		ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("suvamwp203f", 0))));
																	}
																	ActionDoCommand(SignalEvent(OBJECT_SELF, EventUserDefined(2006)));
																}
																else {
																	if (int1 == 2006) {
																		int int12 = d6(1);
																		int int14 = 0;
																		int int15;
																		while (int14 < int12) {
																			int15 = d4(1);
																			if (int15 == 1) {
																				ActionPlayAnimation(10, 1.0, 2.0);
																			}
																			else {
																				if (int15 == 2) {
																					ActionPlayAnimation(113, 1.0, 0.0);
																				}
																				else {
																					if (int15 == 3) {
																						ActionPlayAnimation(102, 1.0, 0.0);
																					}
																					else {
																						ActionPlayAnimation(103, 1.0, 0.0);
																					}
																				}
																			}
																			(int14++);
																		}
																		ActionDoCommand(SignalEvent(OBJECT_SELF, EventUserDefined(2007)));
																	}
																	else {
																		if (int1 == 2007) {
																			SetGlobalBoolean("YAV_SUVAMH", 0);
																		}
																		else {
																			if (int1 == HOSTILE_RETREAT) {
																				UT_ReturnToBase("wp_homebase");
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
					}
				}
			}
		}
	}
}
