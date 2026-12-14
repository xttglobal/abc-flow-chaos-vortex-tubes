/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-8061866311 : ℚ) / 1152921504606846976, (4030931433 : ℚ) / 576460752303423488⟩, ⟨(-4738397901 : ℚ) / 1152921504606846976, (4738397893 : ℚ) / 1152921504606846976⟩, ⟨(-5552433097 : ℚ) / 1152921504606846976, (694054137 : ℚ) / 144115188075855872⟩], ![⟨(-113454409531 : ℚ) / 576460752303423488, (226908821323 : ℚ) / 1152921504606846976⟩, ⟨(-2775523629 : ℚ) / 72057594037927936, (44408378065 : ℚ) / 1152921504606846976⟩, ⟨(-51347878591 : ℚ) / 1152921504606846976, (51347878591 : ℚ) / 1152921504606846976⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state63, box63⟩

end ABCFlow.Leg4Tangent.Q3
