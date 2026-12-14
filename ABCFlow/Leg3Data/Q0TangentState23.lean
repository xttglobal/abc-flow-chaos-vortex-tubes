/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-1006497 : ℚ) / 1152921504606846976, (125813 : ℚ) / 144115188075855872⟩, ⟨(-812371 : ℚ) / 1152921504606846976, (812363 : ℚ) / 1152921504606846976⟩, ⟨(-77803 : ℚ) / 576460752303423488, (77803 : ℚ) / 576460752303423488⟩], ![⟨(-263351739 : ℚ) / 1152921504606846976, (4114871 : ℚ) / 18014398509481984⟩, ⟨(-212624679 : ℚ) / 1152921504606846976, (212624687 : ℚ) / 1152921504606846976⟩, ⟨(-18829461 : ℚ) / 576460752303423488, (37658923 : ℚ) / 1152921504606846976⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state23, box23⟩

end ABCFlow.Leg3Tangent.Q0
