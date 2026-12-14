/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-40779 : ℚ) / 144115188075855872, (163113 : ℚ) / 576460752303423488⟩, ⟨(-113563 : ℚ) / 576460752303423488, (113565 : ℚ) / 576460752303423488⟩, ⟨(-114925 : ℚ) / 1152921504606846976, (57463 : ℚ) / 576460752303423488⟩], ![⟨(-71959887 : ℚ) / 1152921504606846976, (71959885 : ℚ) / 1152921504606846976⟩, ⟨(-12557831 : ℚ) / 288230376151711744, (50231325 : ℚ) / 1152921504606846976⟩, ⟨(-25471851 : ℚ) / 1152921504606846976, (25471849 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state14, box14⟩

end ABCFlow.Leg8Tangent.Q3
