/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-86593755 : ℚ) / 288230376151711744, (86593933 : ℚ) / 288230376151711744⟩, ⟨(-37117985 : ℚ) / 576460752303423488, (37117993 : ℚ) / 576460752303423488⟩, ⟨(-65582543 : ℚ) / 1152921504606846976, (65582543 : ℚ) / 1152921504606846976⟩], ![⟨(-4428590717 : ℚ) / 144115188075855872, (4428590603 : ℚ) / 144115188075855872⟩, ⟨(-488859763 : ℚ) / 288230376151711744, (977719519 : ℚ) / 576460752303423488⟩, ⟨(-604029813 : ℚ) / 576460752303423488, (604029813 : ℚ) / 576460752303423488⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state50, box50⟩

end ABCFlow.Leg4Tangent.Q1
