/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-2691355 : ℚ) / 1152921504606846976, (2691375 : ℚ) / 1152921504606846976⟩, ⟨(-246613 : ℚ) / 144115188075855872, (986451 : ℚ) / 576460752303423488⟩, ⟨(-215993 : ℚ) / 576460752303423488, (431985 : ℚ) / 1152921504606846976⟩], ![⟨(-655349311 : ℚ) / 1152921504606846976, (655349321 : ℚ) / 1152921504606846976⟩, ⟨(-117085343 : ℚ) / 288230376151711744, (117085345 : ℚ) / 288230376151711744⟩, ⟨(-83022889 : ℚ) / 1152921504606846976, (10377861 : ℚ) / 144115188075855872⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state28, box28⟩

end ABCFlow.Leg3Tangent.Q1
