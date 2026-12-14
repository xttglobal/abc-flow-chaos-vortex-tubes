/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-14267205013 : ℚ) / 1152921504606846976, (14267203723 : ℚ) / 1152921504606846976⟩, ⟨(-3776033881 : ℚ) / 288230376151711744, (7552067757 : ℚ) / 576460752303423488⟩, ⟨(-12668406653 : ℚ) / 1152921504606846976, (6334203325 : ℚ) / 576460752303423488⟩], ![⟨(-53007581481 : ℚ) / 288230376151711744, (106015162753 : ℚ) / 576460752303423488⟩, ⟨(-112928781659 : ℚ) / 1152921504606846976, (112928781653 : ℚ) / 1152921504606846976⟩, ⟨(-94231469403 : ℚ) / 1152921504606846976, (11778933675 : ℚ) / 144115188075855872⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state66, box66⟩

end ABCFlow.Leg8Tangent.Q2
