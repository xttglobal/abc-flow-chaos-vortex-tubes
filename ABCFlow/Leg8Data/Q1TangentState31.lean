/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-6113205 : ℚ) / 1152921504606846976, (6113209 : ℚ) / 1152921504606846976⟩, ⟨(-998563 : ℚ) / 288230376151711744, (3994247 : ℚ) / 1152921504606846976⟩, ⟨(-530779 : ℚ) / 576460752303423488, (1061559 : ℚ) / 1152921504606846976⟩], ![⟨(-139850697 : ℚ) / 144115188075855872, (559402795 : ℚ) / 576460752303423488⟩, ⟨(-681576047 : ℚ) / 1152921504606846976, (681576055 : ℚ) / 1152921504606846976⟩, ⟨(-66404859 : ℚ) / 576460752303423488, (66404859 : ℚ) / 576460752303423488⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state31, box31⟩

end ABCFlow.Leg8Tangent.Q1
