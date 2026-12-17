#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	location location1 = GetLocation(GetObjectByTag("sta_way_assdroid", 0));
	location location3 = GetLocation(GetObjectByTag("sta_way_mk2droid", 0));
	location location5 = GetLocation(GetObjectByTag("sta_way_mk4droid", 0));
	location location7 = GetLocation(GetObjectByTag("sta_way_prbdroid", 0));
	location location9 = GetLocation(GetObjectByTag("k45c_way_explosi", 0));
	location location11 = GetLocation(GetObjectByTag("sta_way_wardroid", 0));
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
											if ((nUser == 145)) {
												if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
													object oNearestSta_invis_beam1 = GetNearestObjectByTag("sta_invis_beam1", OBJECT_SELF, 1);
													object oNearestSta_invis_beam2 = GetNearestObjectByTag("sta_invis_beam2", OBJECT_SELF, 1);
													object oNearestSta_invis_beam3 = GetNearestObjectByTag("sta_invis_beam3", OBJECT_SELF, 1);
													object oNearestSta_invis_beam4 = GetNearestObjectByTag("sta_invis_beam4", OBJECT_SELF, 1);
													object oNearestSta_invis_beam5 = GetNearestObjectByTag("sta_invis_beam5", OBJECT_SELF, 1);
													object oNearestSta_invis_beam6 = GetNearestObjectByTag("sta_invis_beam6", OBJECT_SELF, 1);
													effect efVisual = EffectVisualEffect(3011, 0);
													DelayCommand(4.8, ApplyEffectToObject(1, EffectBeam(2037, oNearestSta_invis_beam1, 1, 0), oNearestSta_invis_beam2, 1.2));
													DelayCommand(4.8, ApplyEffectToObject(1, EffectBeam(2037, oNearestSta_invis_beam1, 1, 0), oNearestSta_invis_beam3, 1.2));
													DelayCommand(4.8, ApplyEffectToObject(1, EffectBeam(2037, oNearestSta_invis_beam1, 1, 0), oNearestSta_invis_beam4, 1.2));
													DelayCommand(4.8, ApplyEffectToObject(1, EffectBeam(2037, oNearestSta_invis_beam1, 1, 0), oNearestSta_invis_beam5, 1.2));
													DelayCommand(4.8, ApplyEffectToObject(1, EffectBeam(2037, oNearestSta_invis_beam1, 1, 0), oNearestSta_invis_beam6, 1.2));
													DelayCommand(5.5, ApplyEffectAtLocation(2, efVisual, location11, 0.0));
													DelayCommand(5.5, UT_CreateObject(1, "k45_gen_wardroid", location11));
												}
											}
											else {
												if ((nUser == 245)) {
													UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
													object oK45_gen_wardroid = GetObjectByTag("k45_gen_wardroid", 0);
													effect effect8 = EffectVisualEffect(3005, 0);
													location location13 = GetLocation(oK45_gen_wardroid);
													ApplyEffectAtLocation(0, effect8, location13, 0.0);
													DestroyObject(oK45_gen_wardroid, 0.0, 0, 0.0);
												}
												else {
													if ((nUser == 345)) {
														UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
														object object21 = GetNearestObjectByTag("sta_invis_beam1", OBJECT_SELF, 1);
														object object23 = GetNearestObjectByTag("sta_invis_beam2", OBJECT_SELF, 1);
														object object25 = GetNearestObjectByTag("sta_invis_beam3", OBJECT_SELF, 1);
														object object27 = GetNearestObjectByTag("sta_invis_beam4", OBJECT_SELF, 1);
														object object29 = GetNearestObjectByTag("sta_invis_beam5", OBJECT_SELF, 1);
														object object31 = GetNearestObjectByTag("sta_invis_beam6", OBJECT_SELF, 1);
														effect effect10 = EffectVisualEffect(3008, 0);
														object oSta_way_wardroid = GetObjectByTag("sta_way_wardroid", 0);
														location location15 = GetLocation(oSta_way_wardroid);
														DelayCommand(0.8, ApplyEffectToObject(1, EffectBeam(2049, object21, 1, 0), object23, 1.2));
														DelayCommand(0.8, ApplyEffectToObject(1, EffectBeam(2049, object21, 1, 0), object25, 1.2));
														DelayCommand(0.8, ApplyEffectToObject(1, EffectBeam(2049, object21, 1, 0), object27, 1.2));
														DelayCommand(0.8, ApplyEffectToObject(1, EffectBeam(2049, object21, 1, 0), object29, 1.2));
														DelayCommand(0.8, ApplyEffectToObject(1, EffectBeam(2049, object21, 1, 0), object31, 1.2));
														DelayCommand(1.5, ApplyEffectAtLocation(2, effect10, location11, 0.0));
														DelayCommand(2.45, UT_CreateObject(1, "k45_gen_newdroid", location11));
														location location17 = GetLocation(object31);
														effect effect17 = EffectVisualEffect(3003, 0);
														DelayCommand(2.5, ApplyEffectAtLocation(0, effect17, location17, 0.0));
														DelayCommand(2.6, UT_CreateObject(64, "sta_smoke", location17));
													}
													else {
														if ((nUser == 445)) {
															DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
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
