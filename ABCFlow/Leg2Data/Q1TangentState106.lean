/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-355408786241 : ℚ) / 1152921504606846976, (355408785157 : ℚ) / 1152921504606846976⟩, ⟨(-232460040409 : ℚ) / 1152921504606846976, (58115010099 : ℚ) / 288230376151711744⟩, ⟨(-64505577315 : ℚ) / 576460752303423488, (64505577319 : ℚ) / 576460752303423488⟩], ![⟨(-2979608821867 : ℚ) / 1152921504606846976, (372451102639 : ℚ) / 144115188075855872⟩, ⟨(-840893535009 : ℚ) / 576460752303423488, (1681787070003 : ℚ) / 1152921504606846976⟩, ⟨(-881651752625 : ℚ) / 1152921504606846976, (220412938157 : ℚ) / 288230376151711744⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state106, box106⟩

end ABCFlow.Leg2Tangent.Q1
