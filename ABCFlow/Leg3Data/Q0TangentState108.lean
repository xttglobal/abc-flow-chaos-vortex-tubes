/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-284286569411 : ℚ) / 1152921504606846976, (284286569019 : ℚ) / 1152921504606846976⟩, ⟨(-111054152225 : ℚ) / 576460752303423488, (55527076105 : ℚ) / 288230376151711744⟩, ⟨(-168029294973 : ℚ) / 1152921504606846976, (168029294989 : ℚ) / 1152921504606846976⟩], ![⟨(-2507027758513 : ℚ) / 1152921504606846976, (1253513879967 : ℚ) / 576460752303423488⟩, ⟨(-53258237515 : ℚ) / 36028797018963968, (1704263600483 : ℚ) / 1152921504606846976⟩, ⟨(-1219488497027 : ℚ) / 1152921504606846976, (1219488497019 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state108, box108⟩

end ABCFlow.Leg3Tangent.Q0
