/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-22525 : ℚ) / 1152921504606846976, (22527 : ℚ) / 1152921504606846976⟩, ⟨(-20515 : ℚ) / 1152921504606846976, (10257 : ℚ) / 576460752303423488⟩, ⟨(-145 : ℚ) / 9007199254740992, (9279 : ℚ) / 576460752303423488⟩], ![⟨(-2458123 : ℚ) / 576460752303423488, (614531 : ℚ) / 144115188075855872⟩, ⟨(-4490451 : ℚ) / 1152921504606846976, (4490453 : ℚ) / 1152921504606846976⟩, ⟨(-2031563 : ℚ) / 576460752303423488, (4063127 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state3, box3⟩

end ABCFlow.Leg7Tangent.Q3
