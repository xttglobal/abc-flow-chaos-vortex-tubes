/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-1331635 : ℚ) / 288230376151711744, (2663269 : ℚ) / 576460752303423488⟩, ⟨(-3463603 : ℚ) / 1152921504606846976, (432951 : ℚ) / 144115188075855872⟩, ⟨(-115139 : ℚ) / 144115188075855872, (115139 : ℚ) / 144115188075855872⟩], ![⟨(-1114378113 : ℚ) / 1152921504606846976, (557189047 : ℚ) / 576460752303423488⟩, ⟨(-337458447 : ℚ) / 576460752303423488, (674916883 : ℚ) / 1152921504606846976⟩, ⟨(-2049095 : ℚ) / 18014398509481984, (131142079 : ℚ) / 1152921504606846976⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state31, box31⟩

end ABCFlow.Leg2Tangent.Q3
