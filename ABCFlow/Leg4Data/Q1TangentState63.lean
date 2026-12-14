/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-8016577887 : ℚ) / 1152921504606846976, (4008290587 : ℚ) / 576460752303423488⟩, ⟨(-2359716401 : ℚ) / 576460752303423488, (4719432809 : ℚ) / 1152921504606846976⟩, ⟨(-5521864907 : ℚ) / 1152921504606846976, (5521864907 : ℚ) / 1152921504606846976⟩], ![⟨(-225743664217 : ℚ) / 1152921504606846976, (14108978751 : ℚ) / 72057594037927936⟩, ⟨(-22052828081 : ℚ) / 576460752303423488, (44105656155 : ℚ) / 1152921504606846976⟩, ⟨(-25459468709 : ℚ) / 576460752303423488, (50918937417 : ℚ) / 1152921504606846976⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state63, box63⟩

end ABCFlow.Leg4Tangent.Q1
