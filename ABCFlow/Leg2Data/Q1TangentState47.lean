/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-102638641 : ℚ) / 576460752303423488, (205277079 : ℚ) / 1152921504606846976⟩, ⟨(-2641159 : ℚ) / 72057594037927936, (21129269 : ℚ) / 576460752303423488⟩, ⟨(-17209095 : ℚ) / 576460752303423488, (2151137 : ℚ) / 72057594037927936⟩], ![⟨(-21507001289 : ℚ) / 1152921504606846976, (2688375143 : ℚ) / 144115188075855872⟩, ⟨(-392486659 : ℚ) / 288230376151711744, (1569946631 : ℚ) / 1152921504606846976⟩, ⟨(-808483583 : ℚ) / 1152921504606846976, (3158139 : ℚ) / 4503599627370496⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state47, box47⟩

end ABCFlow.Leg2Tangent.Q1
