/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-1469971 : ℚ) / 1152921504606846976, (1469989 : ℚ) / 1152921504606846976⟩, ⟨(-72557 : ℚ) / 72057594037927936, (580455 : ℚ) / 576460752303423488⟩, ⟨(-224417 : ℚ) / 1152921504606846976, (224417 : ℚ) / 1152921504606846976⟩], ![⟨(-188603525 : ℚ) / 576460752303423488, (188603529 : ℚ) / 576460752303423488⟩, ⟨(-296665141 : ℚ) / 1152921504606846976, (296665147 : ℚ) / 1152921504606846976⟩, ⟨(-3194215 : ℚ) / 72057594037927936, (51107439 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state25, box25⟩

end ABCFlow.Leg3Tangent.Q1
