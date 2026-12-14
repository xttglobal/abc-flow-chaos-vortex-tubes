/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-9979869 : ℚ) / 576460752303423488, (19959685 : ℚ) / 1152921504606846976⟩, ⟨(-7001925 : ℚ) / 1152921504606846976, (3500951 : ℚ) / 576460752303423488⟩, ⟨(-3017119 : ℚ) / 1152921504606846976, (3017117 : ℚ) / 1152921504606846976⟩], ![⟨(-944893591 : ℚ) / 288230376151711744, (1889787171 : ℚ) / 576460752303423488⟩, ⟨(-1022881205 : ℚ) / 1152921504606846976, (1022881195 : ℚ) / 1152921504606846976⟩, ⟨(-271790097 : ℚ) / 1152921504606846976, (135895049 : ℚ) / 576460752303423488⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state37, box37⟩

end ABCFlow.Leg4Tangent.Q0
