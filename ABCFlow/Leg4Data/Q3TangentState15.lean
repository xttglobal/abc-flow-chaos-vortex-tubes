/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-144905 : ℚ) / 576460752303423488, (144909 : ℚ) / 576460752303423488⟩, ⟨(-101489 : ℚ) / 576460752303423488, (25371 : ℚ) / 144115188075855872⟩, ⟨(-86685 : ℚ) / 1152921504606846976, (21671 : ℚ) / 288230376151711744⟩], ![⟨(-41725171 : ℚ) / 576460752303423488, (83450345 : ℚ) / 1152921504606846976⟩, ⟨(-58559647 : ℚ) / 1152921504606846976, (58559649 : ℚ) / 1152921504606846976⟩, ⟨(-25014239 : ℚ) / 1152921504606846976, (25014241 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state15, box15⟩

end ABCFlow.Leg4Tangent.Q3
