/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-731951820713 : ℚ) / 1152921504606846976, (182987955253 : ℚ) / 288230376151711744⟩, ⟨(-86723168151 : ℚ) / 576460752303423488, (43361584075 : ℚ) / 288230376151711744⟩, ⟨(-83352390595 : ℚ) / 1152921504606846976, (83352390599 : ℚ) / 1152921504606846976⟩], ![⟨(-5394924778443 : ℚ) / 1152921504606846976, (1348731195109 : ℚ) / 288230376151711744⟩, ⟨(-279889562783 : ℚ) / 288230376151711744, (559779125557 : ℚ) / 576460752303423488⟩, ⟨(-254695783561 : ℚ) / 576460752303423488, (63673945891 : ℚ) / 144115188075855872⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state101, box101⟩

end ABCFlow.Leg8Tangent.Q1
