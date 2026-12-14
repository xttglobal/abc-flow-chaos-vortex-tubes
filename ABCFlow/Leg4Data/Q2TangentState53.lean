/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-354981689 : ℚ) / 576460752303423488, (709963427 : ℚ) / 1152921504606846976⟩, ⟨(-11696251 : ℚ) / 72057594037927936, (187140013 : ℚ) / 1152921504606846976⟩, ⟨(-166741783 : ℚ) / 1152921504606846976, (166741783 : ℚ) / 1152921504606846976⟩], ![⟨(-58931734539 : ℚ) / 1152921504606846976, (58931734661 : ℚ) / 1152921504606846976⟩, ⟨(-3213146751 : ℚ) / 1152921504606846976, (1606573375 : ℚ) / 576460752303423488⟩, ⟨(-2341870745 : ℚ) / 1152921504606846976, (292733843 : ℚ) / 144115188075855872⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state53, box53⟩

end ABCFlow.Leg4Tangent.Q2
