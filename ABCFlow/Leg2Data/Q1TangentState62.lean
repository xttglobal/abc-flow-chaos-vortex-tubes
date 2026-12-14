/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-7210930215 : ℚ) / 1152921504606846976, (7210928959 : ℚ) / 1152921504606846976⟩, ⟨(-4304086387 : ℚ) / 1152921504606846976, (269005399 : ℚ) / 72057594037927936⟩, ⟨(-2508565921 : ℚ) / 576460752303423488, (5017131845 : ℚ) / 1152921504606846976⟩], ![⟨(-190979248653 : ℚ) / 1152921504606846976, (95489623879 : ℚ) / 576460752303423488⟩, ⟨(-40641816491 : ℚ) / 1152921504606846976, (40641816489 : ℚ) / 1152921504606846976⟩, ⟨(-2919492631 : ℚ) / 72057594037927936, (2919492631 : ℚ) / 72057594037927936⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state62, box62⟩

end ABCFlow.Leg2Tangent.Q1
