/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-1143 : ℚ) / 36028797018963968, (36577 : ℚ) / 1152921504606846976⟩, ⟨(-28455 : ℚ) / 1152921504606846976, (28455 : ℚ) / 1152921504606846976⟩, ⟨(-1873 : ℚ) / 72057594037927936, (14985 : ℚ) / 576460752303423488⟩], ![⟨(-4798733 : ℚ) / 576460752303423488, (1199683 : ℚ) / 144115188075855872⟩, ⟨(-469163 : ℚ) / 72057594037927936, (7506607 : ℚ) / 1152921504606846976⟩, ⟨(-3956661 : ℚ) / 576460752303423488, (7913325 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state5, box5⟩

end ABCFlow.Leg3Tangent.Q0
