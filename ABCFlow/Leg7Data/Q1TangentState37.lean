/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-25452049 : ℚ) / 1152921504606846976, (25451903 : ℚ) / 1152921504606846976⟩, ⟨(-10073445 : ℚ) / 1152921504606846976, (10073405 : ℚ) / 1152921504606846976⟩, ⟨(-2050533 : ℚ) / 576460752303423488, (2050533 : ℚ) / 576460752303423488⟩], ![⟨(-243770017 : ℚ) / 72057594037927936, (3900320289 : ℚ) / 1152921504606846976⟩, ⟨(-1239858705 : ℚ) / 1152921504606846976, (1239858707 : ℚ) / 1152921504606846976⟩, ⟨(-163412169 : ℚ) / 576460752303423488, (326824337 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state37, box37⟩

end ABCFlow.Leg7Tangent.Q1
