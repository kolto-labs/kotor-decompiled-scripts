#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if (GetGlobalBoolean("KOR_END_HOSTILE")) {
			DestroyObject(OBJECT_SELF, 0.0, 1, 0.0);
		}
		if (((!GetIsInConversation(OBJECT_SELF)) && (!GetGlobalBoolean("KOR_END_HOSTILE")))) {
			object oK35_snd_lghtning = GetObjectByTag("k35_snd_lghtning", 0);
			object oK35_snd_screams = GetObjectByTag("k35_snd_screams", 0);
			object oK35_snd_screams2 = GetObjectByTag("k35_snd_screams2", 0);
			effect efBeam = EffectBeam(2038, OBJECT_SELF, 0, 0);
			effect efVisual = EffectVisualEffect(1028, 0);
			int nRandom = d6(1);
			if ((nRandom == 1)) {
				ClearAllActions();
				object oNearestKor35_captive3 = GetNearestObjectByTag("kor35_captive3", OBJECT_SELF, 1);
				AssignCommand(oNearestKor35_captive3, ClearAllActions());
				UT_SetPlotBooleanFlag(oNearestKor35_captive3, SW_PLOT_BOOLEAN_01, 1);
				vector vPosition = GetPosition(oNearestKor35_captive3);
				ActionDoCommand(SetFacingPoint(vPosition));
				ActionCastFakeSpellAtObject(35, oNearestKor35_captive3, 0);
				DelayCommand(1.1, ApplyEffectToObject(1, efBeam, oNearestKor35_captive3, 1.0));
				DelayCommand(1.1, SoundObjectPlay(oK35_snd_lghtning));
				DelayCommand(1.25, ApplyEffectToObject(1, efVisual, oNearestKor35_captive3, 1.0));
				DelayCommand(1.25, SoundObjectPlay(oK35_snd_screams2));
				DelayCommand(1.5, AssignCommand(oNearestKor35_captive3, ActionPlayAnimation(21, 1.0, 1.0)));
				ActionDoCommand(UT_SetPlotBooleanFlag(oNearestKor35_captive3, SW_PLOT_BOOLEAN_01, 0));
			}
			else {
				if ((nRandom == 2)) {
					ClearAllActions();
					object oNearestKor35_captive4 = GetNearestObjectByTag("kor35_captive4", OBJECT_SELF, 1);
					AssignCommand(oNearestKor35_captive4, ClearAllActions());
					UT_SetPlotBooleanFlag(oNearestKor35_captive4, SW_PLOT_BOOLEAN_01, 1);
					vector struct4 = GetPosition(oNearestKor35_captive4);
					ActionDoCommand(SetFacingPoint(struct4));
					ActionCastFakeSpellAtObject(35, oNearestKor35_captive4, 0);
					DelayCommand(1.1, ApplyEffectToObject(1, efBeam, oNearestKor35_captive4, 1.0));
					DelayCommand(1.1, SoundObjectPlay(oK35_snd_lghtning));
					DelayCommand(1.25, ApplyEffectToObject(1, efVisual, oNearestKor35_captive4, 1.0));
					DelayCommand(1.25, SoundObjectPlay(oK35_snd_screams));
					DelayCommand(1.5, AssignCommand(oNearestKor35_captive4, ActionPlayAnimation(21, 1.0, 1.0)));
					ActionDoCommand(UT_SetPlotBooleanFlag(oNearestKor35_captive4, SW_PLOT_BOOLEAN_01, 0));
				}
				else {
					if ((nRandom == 3)) {
						ClearAllActions();
						object oNearestKor35_captive8 = GetNearestObjectByTag("kor35_captive8", OBJECT_SELF, 1);
						AssignCommand(oNearestKor35_captive8, ClearAllActions());
						UT_SetPlotBooleanFlag(oNearestKor35_captive8, SW_PLOT_BOOLEAN_01, 1);
						vector struct6 = GetPosition(oNearestKor35_captive8);
						ActionDoCommand(SetFacingPoint(struct6));
						ActionCastFakeSpellAtObject(35, oNearestKor35_captive8, 0);
						DelayCommand(1.1, ApplyEffectToObject(1, efBeam, oNearestKor35_captive8, 1.0));
						DelayCommand(1.1, SoundObjectPlay(oK35_snd_lghtning));
						DelayCommand(1.25, ApplyEffectToObject(1, efVisual, oNearestKor35_captive8, 1.0));
						DelayCommand(1.25, SoundObjectPlay(oK35_snd_screams2));
						DelayCommand(1.5, AssignCommand(oNearestKor35_captive8, ActionPlayAnimation(21, 1.0, 1.0)));
						ActionDoCommand(UT_SetPlotBooleanFlag(oNearestKor35_captive8, SW_PLOT_BOOLEAN_01, 0));
					}
					else {
						if ((nRandom == 4)) {
							ClearAllActions();
							object oNearestKor35_captive7 = GetNearestObjectByTag("kor35_captive7", OBJECT_SELF, 1);
							AssignCommand(oNearestKor35_captive7, ClearAllActions());
							UT_SetPlotBooleanFlag(oNearestKor35_captive7, SW_PLOT_BOOLEAN_01, 1);
							vector struct8 = GetPosition(oNearestKor35_captive7);
							ActionDoCommand(SetFacingPoint(struct8));
							ActionCastFakeSpellAtObject(35, oNearestKor35_captive7, 0);
							DelayCommand(1.1, ApplyEffectToObject(1, efBeam, oNearestKor35_captive7, 1.0));
							DelayCommand(1.1, SoundObjectPlay(oK35_snd_lghtning));
							DelayCommand(1.25, ApplyEffectToObject(1, efVisual, oNearestKor35_captive7, 1.0));
							DelayCommand(1.25, SoundObjectPlay(oK35_snd_screams));
							DelayCommand(1.5, AssignCommand(oNearestKor35_captive7, ActionPlayAnimation(21, 1.0, 1.0)));
							ActionDoCommand(UT_SetPlotBooleanFlag(oNearestKor35_captive7, SW_PLOT_BOOLEAN_01, 0));
						}
					}
				}
			}
		}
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
											if ((nUser == HOSTILE_RETREAT)) {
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
