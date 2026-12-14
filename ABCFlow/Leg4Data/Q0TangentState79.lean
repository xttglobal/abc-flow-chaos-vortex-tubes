/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-64457102759 : ℚ) / 1152921504606846976, (64457102165 : ℚ) / 1152921504606846976⟩, ⟨(-18389128457 : ℚ) / 576460752303423488, (36778256901 : ℚ) / 1152921504606846976⟩, ⟨(-53055583199 : ℚ) / 1152921504606846976, (6631947901 : ℚ) / 144115188075855872⟩], ![⟨(-572242629885 : ℚ) / 1152921504606846976, (572242629601 : ℚ) / 1152921504606846976⟩, ⟨(-150506392745 : ℚ) / 576460752303423488, (150506392745 : ℚ) / 576460752303423488⟩, ⟨(-432415498541 : ℚ) / 1152921504606846976, (27025968657 : ℚ) / 72057594037927936⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state79, box79⟩

end ABCFlow.Leg4Tangent.Q0
