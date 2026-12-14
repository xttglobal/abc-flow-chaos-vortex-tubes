/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-16657807 : ℚ) / 576460752303423488, (33315687 : ℚ) / 1152921504606846976⟩, ⟨(-4912589 : ℚ) / 576460752303423488, (9825175 : ℚ) / 1152921504606846976⟩, ⟨(-621249 : ℚ) / 144115188075855872, (4969993 : ℚ) / 1152921504606846976⟩], ![⟨(-2724633381 : ℚ) / 576460752303423488, (5449266833 : ℚ) / 1152921504606846976⟩, ⟨(-1116091893 : ℚ) / 1152921504606846976, (1116091901 : ℚ) / 1152921504606846976⟩, ⟨(-10517587 : ℚ) / 36028797018963968, (168281391 : ℚ) / 576460752303423488⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state39, box39⟩

end ABCFlow.Leg3Tangent.Q1
