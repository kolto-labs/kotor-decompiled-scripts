#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if ((GetGlobalNumber("403DXN_Camp_Visited") == 2)) {
			object oWp_mandalore_move5 = GetObjectByTag("wp_mandalore_move3", 0);
			ActionMoveToObject(oWp_mandalore_move5, 0, 1.0);
			ActionWait(6.0);
			oWp_mandalore_move5 = GetObjectByTag("wp_mandalore_move2", 0);
			ActionMoveToObject(oWp_mandalore_move5, 0, 1.0);
			ActionWait(1.0);
			ActionPlayAnimation(15, 1.0, 1.0);
			ActionBarkString(49458);
			ActionWait(4.0);
			ActionPlayAnimation(11, 1.0, 1.0);
			ActionWait(3.0);
			oWp_mandalore_move5 = GetObjectByTag("wp_mandalore_move1", 0);
			ActionMoveToObject(oWp_mandalore_move5, 0, 1.0);
			ActionWait(4.0);
			ActionPlayAnimation(11, 1.0, 1.0);
			ActionWait(3.0);
			ActionPlayAnimation(11, 1.0, 1.0);
			ActionWait(4.0);
			oWp_mandalore_move5 = GetObjectByTag("wp_mandalore_move4", 0);
			ActionMoveToObject(oWp_mandalore_move5, 0, 1.0);
			ActionPlayAnimation(15, 1.0, 1.0);
			ActionWait(6.0);
			oWp_mandalore_move5 = GetObjectByTag("wp_mandalore_move3", 0);
			ActionMoveToObject(oWp_mandalore_move5, 0, 1.0);
			oWp_mandalore_move5 = GetObjectByTag("wp_mandalore_move5", 0);
			ActionMoveToObject(oWp_mandalore_move5, 0, 1.0);
			ActionWait(1.0);
			ActionPlayAnimation(15, 1.0, 1.0);
			ActionWait(3.0);
			ActionPlayAnimation(11, 1.0, 1.0);
			ActionWait(10.0);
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
											if ((nUser == 1011)) {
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
}
