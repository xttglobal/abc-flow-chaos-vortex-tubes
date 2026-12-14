/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-369467 : ℚ) / 1152921504606846976, (369475 : ℚ) / 1152921504606846976⟩, ⟨(-279105 : ℚ) / 1152921504606846976, (69773 : ℚ) / 288230376151711744⟩, ⟨(-85631 : ℚ) / 1152921504606846976, (85629 : ℚ) / 1152921504606846976⟩], ![⟨(-106005575 : ℚ) / 1152921504606846976, (106005581 : ℚ) / 1152921504606846976⟩, ⟨(-40066171 : ℚ) / 576460752303423488, (10016543 : ℚ) / 144115188075855872⟩, ⟨(-1521585 : ℚ) / 72057594037927936, (12172681 : ℚ) / 576460752303423488⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state17, box17⟩

end ABCFlow.Leg4Tangent.Q3
