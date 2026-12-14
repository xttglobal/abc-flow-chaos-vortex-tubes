/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-190319275713 : ℚ) / 1152921504606846976, (23789909465 : ℚ) / 144115188075855872⟩, ⟨(-65558286247 : ℚ) / 1152921504606846976, (16389571561 : ℚ) / 288230376151711744⟩, ⟨(-52961454495 : ℚ) / 1152921504606846976, (26480727249 : ℚ) / 576460752303423488⟩], ![⟨(-839445555629 : ℚ) / 576460752303423488, (839445555145 : ℚ) / 576460752303423488⟩, ⟨(-137723021141 : ℚ) / 288230376151711744, (275446042287 : ℚ) / 576460752303423488⟩, ⟨(-444574606155 : ℚ) / 1152921504606846976, (444574606147 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state85, box85⟩

end ABCFlow.Leg2Tangent.Q3
