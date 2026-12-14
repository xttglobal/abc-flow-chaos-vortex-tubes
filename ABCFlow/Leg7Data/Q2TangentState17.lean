/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-465449 : ℚ) / 1152921504606846976, (465453 : ℚ) / 1152921504606846976⟩, ⟨(-172319 : ℚ) / 576460752303423488, (344645 : ℚ) / 1152921504606846976⟩, ⟨(-13287 : ℚ) / 144115188075855872, (53149 : ℚ) / 576460752303423488⟩], ![⟨(-52936449 : ℚ) / 576460752303423488, (52936451 : ℚ) / 576460752303423488⟩, ⟨(-39225345 : ℚ) / 576460752303423488, (78450695 : ℚ) / 1152921504606846976⟩, ⟨(-12009139 : ℚ) / 576460752303423488, (12009139 : ℚ) / 576460752303423488⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state17, box17⟩

end ABCFlow.Leg7Tangent.Q2
