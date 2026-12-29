#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
						}
						else {
							if (int1 == 1007) {
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
										}
										else {
											if (int1 == 1011) {
												if (GetGlobalNumber("301NAR_IT31_Leave") == 1) {
													object oWP_bike = GetObjectByTag("WP_bike", 0);
													location lLoc = GetLocation(oWP_bike);
													vector struct2 = GetPositionFromLocation(lLoc);
													AssignCommand(OBJECT_SELF, SetFacingPoint(struct2));
													AssignCommand(OBJECT_SELF, ActionPlayAnimation(25, 1.0, (-1.0)));
												}
											}
											else {
												if (int1 == HOSTILE_RETREAT) {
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
