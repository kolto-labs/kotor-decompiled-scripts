#include "k_inc_debug"
#include "k_inc_tres_old"

void main()
{
	object oContainer = OBJECT_SELF;
	if (!GetLocalBoolean(oContainer, 57))
	{
		int nItems = Random(3) + 1;
		SetLocalBoolean(oContainer, 57, TRUE);
		PlaceTreasureJedi(oContainer, nItems);
	}
}
