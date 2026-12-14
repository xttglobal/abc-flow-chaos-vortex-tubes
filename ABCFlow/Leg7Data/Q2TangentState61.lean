/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-920154121 : ℚ) / 144115188075855872, (3680618077 : ℚ) / 576460752303423488⟩, ⟨(-3846367931 : ℚ) / 1152921504606846976, (480795993 : ℚ) / 144115188075855872⟩, ⟨(-1985873789 : ℚ) / 576460752303423488, (3971747579 : ℚ) / 1152921504606846976⟩], ![⟨(-214044091371 : ℚ) / 1152921504606846976, (107022047337 : ℚ) / 576460752303423488⟩, ⟨(-35879205383 : ℚ) / 1152921504606846976, (35879205391 : ℚ) / 1152921504606846976⟩, ⟨(-36413556217 : ℚ) / 1152921504606846976, (18206778109 : ℚ) / 576460752303423488⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state61, box61⟩

end ABCFlow.Leg7Tangent.Q2
