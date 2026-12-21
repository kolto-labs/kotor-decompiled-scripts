#include "k_inc_ai_old"
#include "k_inc_utility"
#include "k_inc_fab"

void main()
{
	int nEvent = GetUserDefinedEventNumber();
	if (nEvent == 1001)
	{
		if (!GetLocalBoolean(OBJECT_SELF, 40))
		{
			location lFollow = FAB_Behind(GetFirstPC(), 2.5 + IntToFloat(d6()));
			ActionMoveToLocation(lFollow, TRUE);
		}
	}
	else if (nEvent == 1002) {}
	else if (nEvent == 1003) {}
	else if (nEvent == 1004) {}
	else if (nEvent == 1005) {}
	else if (nEvent == 1006) {}
	else if (nEvent == 1007) {}
	else if (nEvent == 1008) {}
	else if (nEvent == 1009) {}
	else if (nEvent == 1010) {}
	else if (nEvent == 1011) {}
	else if (nEvent == HOSTILE_RETREAT)
		UT_ReturnToBase("wp_homebase");
}
