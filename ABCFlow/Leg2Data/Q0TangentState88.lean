/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-285549071867 : ℚ) / 1152921504606846976, (285549071293 : ℚ) / 1152921504606846976⟩, ⟨(-34018438289 : ℚ) / 576460752303423488, (68036876565 : ℚ) / 1152921504606846976⟩, ⟨(-42728841999 : ℚ) / 1152921504606846976, (10682210501 : ℚ) / 288230376151711744⟩], ![⟨(-625531586151 : ℚ) / 288230376151711744, (2502126345009 : ℚ) / 1152921504606846976⟩, ⟨(-71117084727 : ℚ) / 144115188075855872, (568936677795 : ℚ) / 1152921504606846976⟩, ⟨(-356793189103 : ℚ) / 1152921504606846976, (356793189115 : ℚ) / 1152921504606846976⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state88, box88⟩

end ABCFlow.Leg2Tangent.Q0
