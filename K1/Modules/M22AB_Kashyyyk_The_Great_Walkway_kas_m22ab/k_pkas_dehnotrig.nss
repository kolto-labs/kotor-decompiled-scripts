// Byte code does not match

#include "k_inc_utility"
#include "k_inc_generic"
 
 void main() {
 	
 	object oEntering = GetEnteringObject();
 	
 	if (GetIsPC(oEntering) == TRUE)
 		{
 			UT_NPC_InitConversation("kas22_dehno_01", "", OBJECT_INVALID);
 			DestroyObject(OBJECT_SELF);
 		}
 }
