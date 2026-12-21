#include "k_inc_utility"

void main() {

	if (GetGlobalBoolean("UNK_TILES") == FALSE)
		{
			if (UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel02", 0)) == TRUE)
				{
					AssignCommand(GetObjectByTag("FloorPanel02", 0), ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
					UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel02", 0), FALSE);
				}
				else
					{
						AssignCommand(GetObjectByTag("FloorPanel02", 0), ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
						UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel02", 0), TRUE);
					}

			if (UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel04", 0)) == TRUE)
				{
					AssignCommand(GetObjectByTag("FloorPanel04", 0), ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
					UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel04", 0), FALSE);
				}
				else
					{
						AssignCommand(GetObjectByTag("FloorPanel04", 0), ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
						UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel04", 0), TRUE);
					}

			if (UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel05", 0)) == TRUE)
				{
					AssignCommand(GetObjectByTag("FloorPanel05", 0), ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
					UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel05", 0), FALSE);
				}
				else
					{
						AssignCommand(GetObjectByTag("FloorPanel05", 0), ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
						UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel05", 0), TRUE);
					}

			if (UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel06", 0)) == TRUE)
				{
					AssignCommand(GetObjectByTag("FloorPanel06", 0), ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
					UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel06", 0), FALSE);
				}
				else
					{
						AssignCommand(GetObjectByTag("FloorPanel06", 0), ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
						UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel06", 0), TRUE);
					}

			if (UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel08", 0)) == TRUE)
				{
					AssignCommand(GetObjectByTag("FloorPanel08", 0), ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
					UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel08", 0), FALSE);
				}
				else
					{
						AssignCommand(GetObjectByTag("FloorPanel08", 0), ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
						UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel08", 0), TRUE);
					}
		}

	if (UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel01", 0)) == TRUE
	&& UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel02", 0)) == TRUE
	&& UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel03", 0)) == TRUE
	&& UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel04", 0)) == TRUE
	&& UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel05", 0)) == TRUE
	&& UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel06", 0)) == TRUE
	&& UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel07", 0)) == TRUE
	&& UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel08", 0)) == TRUE
	&& UT_GetTalkedToBooleanFlag(GetObjectByTag("FloorPanel09", 0)) == TRUE
	&& GetGlobalBoolean("UNK_TILES") == FALSE)
		{
			SetGlobalBoolean("UNK_TILES", TRUE);

			AssignCommand(GetObjectByTag("PanelReset", 0), ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
			PlaySound("cs_puzzledone");
			ActionOpenDoor(GetObjectByTag("unk44_massdoor", 0));
		}
}
