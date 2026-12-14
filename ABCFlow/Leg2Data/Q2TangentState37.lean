/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-11442785 : ℚ) / 576460752303423488, (11442819 : ℚ) / 576460752303423488⟩, ⟨(-8072907 : ℚ) / 1152921504606846976, (8072921 : ℚ) / 1152921504606846976⟩, ⟨(-3482109 : ℚ) / 1152921504606846976, (1741055 : ℚ) / 576460752303423488⟩], ![⟨(-949569883 : ℚ) / 288230376151711744, (3798279529 : ℚ) / 1152921504606846976⟩, ⟨(-1033424837 : ℚ) / 1152921504606846976, (1033424833 : ℚ) / 1152921504606846976⟩, ⟨(-275646475 : ℚ) / 1152921504606846976, (275646477 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state37, box37⟩

end ABCFlow.Leg2Tangent.Q2
