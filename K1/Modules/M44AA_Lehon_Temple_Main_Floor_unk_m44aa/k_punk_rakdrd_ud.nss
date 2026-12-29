#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
	}
	else {
		if ((int1 == 1002)) {
		}
		else {
			if ((int1 == 1003)) {
			}
			else {
				if ((int1 == 1004)) {
				}
				else {
					if ((int1 == 1005)) {
					}
					else {
						if ((int1 == 1006)) {
						}
						else {
							if ((int1 == 1007)) {
							}
							else {
								if ((int1 == 1008)) {
								}
								else {
									if ((int1 == 1009)) {
									}
									else {
										if ((int1 == 1010)) {
										}
										else {
											if ((int1 == 2000)) {
												effect efNext = GetFirstEffect(OBJECT_SELF);
												while (GetIsEffectValid(efNext)) {
													if ((GetEffectType(efNext) == 54)) {
														RemoveEffect(OBJECT_SELF, efNext);
													}
													efNext = GetNextEffect(OBJECT_SELF);
												}
												ClearAllEffects();
												UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
												SetPlotFlag(OBJECT_SELF, 0);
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
