#include "k_inc_util_old"
#include "k_inc_tres_old"
void main()
{
    if(!UT_GetTalkedToBooleanFlag(OBJECT_SELF))
    {
        UT_SetTalkedToBooleanFlag(OBJECT_SELF,TRUE);
        SWTR_PopulateTreasure(OBJECT_SELF,SWTR_TABLE_SHADOWLANDS_CONTAINER_HIGH,2);
    }
}
