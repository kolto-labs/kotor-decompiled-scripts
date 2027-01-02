#include "k_inc_generic"
#include "k_inc_utility"

// Prototypes
string sub6(int intParam1);
object sub5(int intParam1, string stringParam2);
string sub4(int intParam1);
object sub3(int intParam1, string stringParam2);
void sub2();
string sub1(int intParam1);

string sub6(int intParam1) {
	switch (intParam1) {
		case 0:
			return "remote";
			break;
	}
	return "ERROR";
}

object sub5(int intParam1, string stringParam2) {
	string string1;
	if ((stringParam2 == "WP_gspawn_")) {
		string string2 = sub6(intParam1);
		if ((string2 == "ERROR")) {
			return OBJECT_INVALID;
		}
		string1 = (stringParam2 + string2);
	}
	else {
		string1 = stringParam2;
	}
	object object1 = GetObjectByTag(string1, 0);
	object object3;
	if (GetIsObjectValid(object1)) {
		object3 = SpawnAvailablePUP(intParam1, GetLocation(object1));
		if (GetIsObjectValid(object3)) {
			return object3;
		}
	}
	return OBJECT_INVALID;
}

string sub4(int intParam1) {
	switch (intParam1) {
		case 0:
			return "atton";
			break;
		case 1:
			return "baodur";
			break;
		case 2:
			return "mand";
			break;
		case 11:
			return "disciple";
			break;
		case 3:
			return "g0t0";
			break;
		case 4:
			return "handmaiden";
			break;
		case 10:
			return "hanharr";
			break;
		case 5:
			return "hk47";
			break;
		case 6:
			return "kreia";
			break;
		case 7:
			return "mira";
			break;
		case 8:
			return "t3m4";
			break;
		case 9:
			return "visasmarr";
			break;
	}
	return "ERROR";
}

object sub3(int intParam1, string stringParam2) {
	string string1;
	if ((stringParam2 == "WP_gspawn_")) {
		string string2 = sub4(intParam1);
		if ((string2 == "ERROR")) {
			return OBJECT_INVALID;
		}
		string1 = (stringParam2 + string2);
	}
	else {
		string1 = stringParam2;
	}
	object object1 = GetObjectByTag(string1, 0);
	object object3;
	if (GetIsObjectValid(object1)) {
		object3 = SpawnAvailableNPC(intParam1, GetLocation(object1));
		if (GetIsObjectValid(object3)) {
			SetCreatureAILevel(object3, 3);
			return object3;
		}
	}
	return OBJECT_INVALID;
}

void sub2() {
	int int1 = 0;
	while ((int1 < 12)) {
		if ((GetNPCSelectability(int1) != (-1))) {
			if ((!GetIsObjectValid(sub3(int1, "WP_gspawn_")))) {
				AurPostString("NPC could not spawn, invalid NPC or invalid location!", 5, 15, 10.0);
			}
			else {
				if ((int1 == 1)) {
					sub5(0, "WP_gspawn_");
				}
			}
		}
		(int1++);
	}
}

string sub1(int intParam1) {
	switch (intParam1) {
		case 0:
			return "atton";
			break;
		case 1:
			return "baodur";
			break;
		case 2:
			return "mand";
			break;
		case 11:
			return "disciple";
			break;
		case 3:
			return "g0t0";
			break;
		case 4:
			return "handmaiden";
			break;
		case 10:
			return "hanharr";
			break;
		case 5:
			return "hk47";
			break;
		case 6:
			return "";
			break;
		case 7:
			return "mira";
			break;
		case 8:
			return "t3m4";
			break;
		case 9:
			return "visasmarr";
			break;
	}
	return "ERROR";
}

void main() {
	int nParam1 = GetScriptParameter(1);
	if ((nParam1 == 1)) {
		object oPC = GetFirstPC();
		AssignCommand(oPC, ActionJumpToObject(GetObjectByTag("wp_visaspc_sp", 0), 1));
		AssignCommand(oPC, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_visaspc_001", 0)), 0));
	}
	else {
		if ((nParam1 == 2)) {
			AssignCommand(GetFirstPC(), ActionPlayAnimation(10010, 1.0, 0.0));
		}
		else {
			if ((nParam1 == 3)) {
				AssignCommand(GetFirstPC(), ActionPlayAnimation(10011, 1.0, 0.0));
				object object7 = SpawnAvailableNPC(6, GetLocation(GetObjectByTag("wp_kreia_cut_3", 0)));
				object object10 = SpawnAvailableNPC(4, GetLocation(GetObjectByTag("wp_disc_cut_1", 0)));
				object object13 = SpawnAvailableNPC(0, Location(Vector(23.67767, 54.79356, 1.8), 0.0));
				object object15 = SpawnAvailableNPC(1, Location(Vector(21.55234, 51.09933, 1.8), 90.0));
				object object17 = SpawnAvailableNPC(11, GetLocation(GetObjectByTag("wp_disc_cut_1", 0)));
			}
			else {
				if ((nParam1 == 4)) {
					AssignCommand(GetFirstPC(), ActionMoveToObject(GetObjectByTag("wp_visaspc_002", 0), 0, 1.0));
				}
				else {
					if ((nParam1 == 5)) {
						AssignCommand(GetObjectByTag("VisasCut", 0), ActionPlayAnimation(3, 1.0, (-1.0)));
					}
					else {
						if ((nParam1 == 6)) {
							AssignCommand(GetObjectByTag("VisasCut", 0), ActionMoveToObject(GetObjectByTag("wp_visas_001", 0), 0, 1.0));
						}
						else {
							if ((nParam1 == 7)) {
								object oVisasCut = GetObjectByTag("VisasCut", 0);
								AssignCommand(oVisasCut, ClearAllActions());
								CreatureFlourishWeapon(oVisasCut);
							}
							else {
								if ((nParam1 == 8)) {
									object object27 = GetObjectByTag("VisasCut", 0);
									ChangeToStandardFaction(object27, 1);
									AssignCommand(object27, ActionAttack(GetFirstPC(), 0));
								}
								else {
									if ((nParam1 == 9)) {
										int int3 = 0;
										object object30;
										int3 = 0;
										while ((int3 < 12)) {
											object30 = GetObjectByTag(sub1(int3), 0);
											SetMinOneHP(object30, 0);
											(++int3);
										}
										AddAvailableNPCByTemplate(9, "p_visas");
										CreateObject(1, "visasbed", GetLocation(GetObjectByTag("wp_visas_002", 0)), 0);
										DelayCommand(1.0, AssignCommand(GetObjectByTag("VisasBed", 0), ActionPlayAnimation(10375, 1.0, (-1.0))));
										AssignCommand(GetFirstPC(), ActionJumpToObject(GetObjectByTag("wp_visaspc_003", 0), 1));
										AssignCommand(GetObjectByTag("Atton", 0), ActionJumpToObject(GetObjectByTag("wp_atton_001", 0), 1));
										AssignCommand(GetObjectByTag("Disciple", 0), ClearAllActions());
										AssignCommand(GetObjectByTag("Handmaiden", 0), ClearAllActions());
										AssignCommand(GetObjectByTag("Handmaiden", 0), ActionJumpToLocation(Location(Vector(50.5172, 36.86996, 1.8), 145.0)));
										AssignCommand(GetObjectByTag("Disciple", 0), ActionJumpToLocation(Location(Vector(50.5172, 36.86996, 1.8), 145.0)));
									}
									else {
										if ((nParam1 == 10)) {
											object object43 = GetFirstPC();
											AssignCommand(object43, ClearAllActions());
											AssignCommand(object43, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_visaspc_004", 0)), 0));
										}
										else {
											if ((nParam1 == 11)) {
												object object46 = GetFirstPC();
												SetLockOrientationInDialog(object46, 1);
												AssignCommand(GetFirstPC(), ActionMoveToObject(GetObjectByTag("wp_visaspc_005", 0), 0, 1.0));
												DelayCommand(0.5, AssignCommand(GetObjectByTag("Handmaiden", 0), ActionMoveToObject(GetObjectByTag("wp_disciple_002", 0), 0, 1.0)));
											}
											else {
												if ((nParam1 == 12)) {
													ActionPauseConversation();
													AssignCommand(GetFirstPC(), ActionMoveToObject(GetObjectByTag("wp_visaspc_005", 0), 0, 1.0));
													DelayCommand(0.7, AssignCommand(GetObjectByTag("Disciple", 0), ActionMoveToObject(GetObjectByTag("wp_disciple_002", 0), 0, 1.0)));
													DelayCommand(4.5, ActionResumeConversation());
												}
												else {
													if ((nParam1 == 13)) {
														AssignCommand(GetFirstPC(), ClearAllActions());
														object oHandmaiden = GetObjectByTag("Handmaiden", 0);
														object oDisciple = GetObjectByTag("Disciple", 0);
														AssignCommand(GetFirstPC(), SetFacingPoint(GetPosition(oHandmaiden)));
														AssignCommand(GetFirstPC(), SetFacingPoint(GetPosition(oDisciple)));
														AssignCommand(GetObjectByTag("Disciple", 0), ClearAllActions());
														AssignCommand(GetObjectByTag("Handmaiden", 0), ClearAllActions());
													}
													else {
														if ((nParam1 == 14)) {
															ActionPauseConversation();
															sub2();
															DelayCommand(0.4, ActionResumeConversation());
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