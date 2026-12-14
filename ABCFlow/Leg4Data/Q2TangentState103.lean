/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-340607849849 : ℚ) / 576460752303423488, (340607849963 : ℚ) / 576460752303423488⟩, ⟨(-82887780163 : ℚ) / 576460752303423488, (82887780161 : ℚ) / 576460752303423488⟩, ⟨(-76757098163 : ℚ) / 1152921504606846976, (76757098165 : ℚ) / 1152921504606846976⟩], ![⟨(-2851575095477 : ℚ) / 576460752303423488, (5703150191479 : ℚ) / 1152921504606846976⟩, ⟨(-1201646251985 : ℚ) / 1152921504606846976, (600823125999 : ℚ) / 576460752303423488⟩, ⟨(-131520756939 : ℚ) / 288230376151711744, (65760378469 : ℚ) / 144115188075855872⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state103, box103⟩

end ABCFlow.Leg4Tangent.Q2
