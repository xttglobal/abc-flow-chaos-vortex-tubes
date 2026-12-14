/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-3964115 : ℚ) / 288230376151711744, (15856533 : ℚ) / 1152921504606846976⟩, ⟨(-6132729 : ℚ) / 1152921504606846976, (3066379 : ℚ) / 576460752303423488⟩, ⟨(-2432783 : ℚ) / 1152921504606846976, (152049 : ℚ) / 72057594037927936⟩], ![⟨(-1566018313 : ℚ) / 576460752303423488, (3132036529 : ℚ) / 1152921504606846976⟩, ⟨(-976294137 : ℚ) / 1152921504606846976, (488147053 : ℚ) / 576460752303423488⟩, ⟨(-61108505 : ℚ) / 288230376151711744, (244434019 : ℚ) / 1152921504606846976⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state36, box36⟩

end ABCFlow.Leg4Tangent.Q1
