/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-13919829 : ℚ) / 288230376151711744, (27839657 : ℚ) / 576460752303423488⟩, ⟨(-14143651 : ℚ) / 1152921504606846976, (14143653 : ℚ) / 1152921504606846976⟩, ⟨(-8316315 : ℚ) / 1152921504606846976, (2079079 : ℚ) / 288230376151711744⟩], ![⟨(-3877275883 : ℚ) / 576460752303423488, (7754551667 : ℚ) / 1152921504606846976⟩, ⟨(-600725725 : ℚ) / 576460752303423488, (75090715 : ℚ) / 72057594037927936⟩, ⟨(-206765965 : ℚ) / 576460752303423488, (206765965 : ℚ) / 576460752303423488⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state41, box41⟩

end ABCFlow.Leg2Tangent.Q3
