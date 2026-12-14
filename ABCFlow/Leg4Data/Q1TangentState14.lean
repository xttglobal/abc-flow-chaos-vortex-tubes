/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-248319 : ℚ) / 1152921504606846976, (248319 : ℚ) / 1152921504606846976⟩, ⟨(-173069 : ℚ) / 1152921504606846976, (173073 : ℚ) / 1152921504606846976⟩, ⟨(-87489 : ℚ) / 1152921504606846976, (87491 : ℚ) / 1152921504606846976⟩], ![⟨(-71532565 : ℚ) / 1152921504606846976, (71532565 : ℚ) / 1152921504606846976⟩, ⟨(-49984179 : ℚ) / 1152921504606846976, (12496043 : ℚ) / 288230376151711744⟩, ⟨(-25317861 : ℚ) / 1152921504606846976, (12658929 : ℚ) / 576460752303423488⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state14, box14⟩

end ABCFlow.Leg4Tangent.Q1
