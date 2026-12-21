#include "k_inc_utility"
#include "k_inc_fakecombat"

void ResumePerformance(object oPerformer) {
	event eEvent = EventUserDefined(1011);
	SignalEvent(oPerformer, eEvent);
}

void StopPerformance(object oPerformer) {
	AssignCommand(oPerformer, ClearAllActions());
	AssignCommand(oPerformer, ActionPlayAnimation(ANIMATION_LOOPING_READY, 1.0, (-1.0)));
	UT_SetPlotBooleanFlag(oPerformer, SW_PLOT_BOOLEAN_01, 1);
}

void main() {
	int nParam1 = GetScriptParameter(1);
	if ((nParam1 == 1)) {
		SetGlobalFadeIn(0.1, 2.0, 0.0, 0.0, 0.0);
		AssignCommand(GetObjectByTag("csd1", 0), ActionMoveToObject(GetObjectByTag("wp_csd1_001", 0), 0, 1.0));
		AssignCommand(GetObjectByTag("csd1", 0), ActionDoCommand(SetFacing(GetFacing(GetObjectByTag("wp_csd1_001", 0)))));
		AssignCommand(GetObjectByTag("csd2", 0), ActionMoveToObject(GetObjectByTag("wp_csd2_001", 0), 0, 1.0));
		SetLockOrientationInDialog(GetObjectByTag("207_falt", 0), 1);
		SetLockOrientationInDialog(GetObjectByTag("csd1", 0), 1);
		SetLockOrientationInDialog(GetObjectByTag("csd2", 0), 1);
	}
	else {
		if ((nParam1 == 2)) {
			FAI_EnableFakeMode(GetObjectByTag("csd2", 0), 22);
			FAI_EnableFakeMode(GetObjectByTag("207_falt", 0), 22);
			AssignCommand(GetObjectByTag("207_falt", 0), ActionEquipMostDamagingRanged(OBJECT_INVALID));
			DelayCommand(0.8, FAI_PerformFakeAttack(GetObjectByTag("207_falt", 0), GetObjectByTag("csd2", 0), 0));
			DelayCommand(1.8, FAI_PerformFakeAttack(GetObjectByTag("csd2", 0), GetObjectByTag("207_falt", 0), 1));
			SoundObjectStop(GetObjectByTag("Cantena_band_01a", 0));
			StopPerformance(GetObjectByTag("207TEL_bith1", 0));
			StopPerformance(GetObjectByTag("207TEL_bith3", 0));
			StopPerformance(GetObjectByTag("207TEL_bith4", 0));
			StopPerformance(GetObjectByTag("MusicRoomT021", 0));
			StopPerformance(GetObjectByTag("MusicRoomT021", 1));
			StopPerformance(GetObjectByTag("ramana", 0));
		}
		else {
			if ((nParam1 == 3)) {
				DelayCommand(1.0, ResumePerformance(GetObjectByTag("207TEL_bith1", 0)));
				DelayCommand(1.0, ResumePerformance(GetObjectByTag("207TEL_bith3", 0)));
				DelayCommand(1.0, ResumePerformance(GetObjectByTag("207TEL_bith4", 0)));
				DelayCommand(1.0, ResumePerformance(GetObjectByTag("MusicRoomT021", 0)));
				DelayCommand(1.0, ResumePerformance(GetObjectByTag("MusicRoomT021", 1)));
				DelayCommand(1.0, ResumePerformance(GetObjectByTag("ramana", 0)));
				DelayCommand(1.0, SoundObjectPlay(GetObjectByTag("Cantena_band_01a", 0)));
			}
			else {
				if ((nParam1 == 4)) {
					AssignCommand(GetObjectByTag("207_falt", 0), ClearAllActions());
					AssignCommand(GetObjectByTag("207_falt", 0), ActionDoCommand(SetFacing(270.0)));
				}
				else {
					if ((nParam1 == 5)) {
						AssignCommand(GetObjectByTag("csd1", 0), ActionMoveToObject(GetObjectByTag("wp_csd1_sp", 0), 0, 1.0));
						AssignCommand(GetObjectByTag("csd2", 0), ActionMoveToObject(GetObjectByTag("wp_csd2_sp", 0), 0, 1.0));
						DelayCommand(3.0, DestroyObject(GetObjectByTag("csd1", 0), 0.0, 1, 0.0, 0));
						DelayCommand(3.0, DestroyObject(GetObjectByTag("csd2", 0), 0.0, 1, 0.0, 0));
						SetGlobalFadeOut(0.1, 2.0, 0.0, 0.0, 0.0);
						AssignCommand(GetFirstPC(), DelayCommand(3.0, SetGlobalFadeIn(0.1, 2.0, 0.0, 0.0, 0.0)));
					}
				}
			}
		}
	}
}
