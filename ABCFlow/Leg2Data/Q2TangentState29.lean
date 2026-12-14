/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-3544179 : ℚ) / 1152921504606846976, (3544197 : ℚ) / 1152921504606846976⟩, ⟨(-2512811 : ℚ) / 1152921504606846976, (1256411 : ℚ) / 576460752303423488⟩, ⟨(-583579 : ℚ) / 1152921504606846976, (145895 : ℚ) / 288230376151711744⟩], ![⟨(-392555687 : ℚ) / 576460752303423488, (392555687 : ℚ) / 576460752303423488⟩, ⟨(-66966777 : ℚ) / 144115188075855872, (267867107 : ℚ) / 576460752303423488⟩, ⟨(-24321207 : ℚ) / 288230376151711744, (48642413 : ℚ) / 576460752303423488⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state29, box29⟩

end ABCFlow.Leg2Tangent.Q2
