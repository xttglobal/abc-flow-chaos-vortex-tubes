/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-148155235 : ℚ) / 576460752303423488, (148154985 : ℚ) / 576460752303423488⟩, ⟨(-31349049 : ℚ) / 576460752303423488, (31349035 : ℚ) / 576460752303423488⟩, ⟨(-51400735 : ℚ) / 1152921504606846976, (51400737 : ℚ) / 1152921504606846976⟩], ![⟨(-13517667069 : ℚ) / 576460752303423488, (13517667079 : ℚ) / 576460752303423488⟩, ⟨(-259945301 : ℚ) / 144115188075855872, (1039781205 : ℚ) / 576460752303423488⟩, ⟨(-1108018279 : ℚ) / 1152921504606846976, (1108018279 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state48, box48⟩

end ABCFlow.Leg7Tangent.Q0
