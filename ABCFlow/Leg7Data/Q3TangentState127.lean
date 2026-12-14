/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-7630225087581 : ℚ) / 1152921504606846976, (7630225086907 : ℚ) / 1152921504606846976⟩, ⟨(-1132693855129 : ℚ) / 1152921504606846976, (1132693855141 : ℚ) / 1152921504606846976⟩, ⟨(-45204375315 : ℚ) / 144115188075855872, (180817501263 : ℚ) / 576460752303423488⟩], ![⟨(-48848926597467 : ℚ) / 1152921504606846976, (24424463299637 : ℚ) / 576460752303423488⟩, ⟨(-3557144361209 : ℚ) / 576460752303423488, (1778572180619 : ℚ) / 288230376151711744⟩, ⟨(-69901096847 : ℚ) / 36028797018963968, (2236835099137 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state127, box127⟩

end ABCFlow.Leg7Tangent.Q3
