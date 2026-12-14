/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-15625353 : ℚ) / 576460752303423488, (3906329 : ℚ) / 144115188075855872⟩, ⟨(-4583245 : ℚ) / 576460752303423488, (9166467 : ℚ) / 1152921504606846976⟩, ⟨(-4633683 : ℚ) / 1152921504606846976, (2316841 : ℚ) / 576460752303423488⟩], ![⟨(-5429899747 : ℚ) / 1152921504606846976, (2714949857 : ℚ) / 576460752303423488⟩, ⟨(-1106610041 : ℚ) / 1152921504606846976, (1106610033 : ℚ) / 1152921504606846976⟩, ⟨(-41547995 : ℚ) / 144115188075855872, (332383961 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state39, box39⟩

end ABCFlow.Leg4Tangent.Q0
