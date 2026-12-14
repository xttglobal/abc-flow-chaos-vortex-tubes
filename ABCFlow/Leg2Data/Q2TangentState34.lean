/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-11277995 : ℚ) / 1152921504606846976, (2819509 : ℚ) / 288230376151711744⟩, ⟨(-5365059 : ℚ) / 1152921504606846976, (5365073 : ℚ) / 1152921504606846976⟩, ⟨(-1805215 : ℚ) / 1152921504606846976, (902607 : ℚ) / 576460752303423488⟩], ![⟨(-132394207 : ℚ) / 72057594037927936, (1059153655 : ℚ) / 576460752303423488⟩, ⟨(-871659343 : ℚ) / 1152921504606846976, (217914835 : ℚ) / 288230376151711744⟩, ⟨(-48831627 : ℚ) / 288230376151711744, (195326509 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state34, box34⟩

end ABCFlow.Leg2Tangent.Q2
