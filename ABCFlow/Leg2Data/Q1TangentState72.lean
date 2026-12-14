/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-18841821455 : ℚ) / 1152921504606846976, (18841820943 : ℚ) / 1152921504606846976⟩, ⟨(-28272506685 : ℚ) / 1152921504606846976, (28272506677 : ℚ) / 1152921504606846976⟩, ⟨(-21766870529 : ℚ) / 1152921504606846976, (10883435267 : ℚ) / 576460752303423488⟩], ![⟨(-104700711307 : ℚ) / 576460752303423488, (104700711125 : ℚ) / 576460752303423488⟩, ⟨(-239214955833 : ℚ) / 1152921504606846976, (239214955827 : ℚ) / 1152921504606846976⟩, ⟨(-91480048587 : ℚ) / 576460752303423488, (22870012147 : ℚ) / 144115188075855872⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state72, box72⟩

end ABCFlow.Leg2Tangent.Q1
