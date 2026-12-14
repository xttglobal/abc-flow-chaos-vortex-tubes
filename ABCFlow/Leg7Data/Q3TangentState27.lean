/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2574919 : ℚ) / 1152921504606846976, (1287459 : ℚ) / 576460752303423488⟩, ⟨(-993247 : ℚ) / 576460752303423488, (248311 : ℚ) / 144115188075855872⟩, ⟨(-421941 : ℚ) / 1152921504606846976, (421941 : ℚ) / 1152921504606846976⟩], ![⟨(-136354701 : ℚ) / 288230376151711744, (8522169 : ℚ) / 18014398509481984⟩, ⟨(-416225015 : ℚ) / 1152921504606846976, (208112513 : ℚ) / 576460752303423488⟩, ⟨(-38301267 : ℚ) / 576460752303423488, (76602537 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state27, box27⟩

end ABCFlow.Leg7Tangent.Q3
