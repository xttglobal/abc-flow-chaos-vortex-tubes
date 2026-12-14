/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-76768841 : ℚ) / 576460752303423488, (153537601 : ℚ) / 1152921504606846976⟩, ⟨(-2008493 : ℚ) / 72057594037927936, (32135883 : ℚ) / 1152921504606846976⟩, ⟨(-24460447 : ℚ) / 1152921504606846976, (12230223 : ℚ) / 576460752303423488⟩], ![⟨(-15478710765 : ℚ) / 1152921504606846976, (1934838903 : ℚ) / 144115188075855872⟩, ⟨(-1417618431 : ℚ) / 1152921504606846976, (88601153 : ℚ) / 72057594037927936⟩, ⟨(-651411583 : ℚ) / 1152921504606846976, (5089153 : ℚ) / 9007199254740992⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state45, box45⟩

end ABCFlow.Leg8Tangent.Q0
