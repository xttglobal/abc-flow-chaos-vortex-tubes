/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-4633792761 : ℚ) / 72057594037927936, (37070342241 : ℚ) / 576460752303423488⟩, ⟨(-32780975503 : ℚ) / 1152921504606846976, (32780975509 : ℚ) / 1152921504606846976⟩, ⟨(-25913958637 : ℚ) / 576460752303423488, (51827917263 : ℚ) / 1152921504606846976⟩], ![⟨(-708687977187 : ℚ) / 1152921504606846976, (88585997053 : ℚ) / 144115188075855872⟩, ⟨(-147365477029 : ℚ) / 576460752303423488, (36841369257 : ℚ) / 144115188075855872⟩, ⟨(-464786123261 : ℚ) / 1152921504606846976, (58098265405 : ℚ) / 144115188075855872⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state80, box80⟩

end ABCFlow.Leg3Tangent.Q3
