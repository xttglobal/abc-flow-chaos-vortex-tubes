/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-739977 : ℚ) / 1152921504606846976, (92497 : ℚ) / 144115188075855872⟩, ⟨(-599545 : ℚ) / 1152921504606846976, (599541 : ℚ) / 1152921504606846976⟩, ⟨(-16387 : ℚ) / 144115188075855872, (131095 : ℚ) / 1152921504606846976⟩], ![⟨(-80309351 : ℚ) / 576460752303423488, (20077339 : ℚ) / 144115188075855872⟩, ⟨(-65114455 : ℚ) / 576460752303423488, (16278615 : ℚ) / 144115188075855872⟩, ⟨(-13671693 : ℚ) / 576460752303423488, (13671695 : ℚ) / 576460752303423488⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state20, box20⟩

end ABCFlow.Leg8Tangent.Q0
