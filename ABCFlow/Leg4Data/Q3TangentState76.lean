/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-37265886795 : ℚ) / 1152921504606846976, (37265885691 : ℚ) / 1152921504606846976⟩, ⟨(-37770051689 : ℚ) / 1152921504606846976, (37770051673 : ℚ) / 1152921504606846976⟩, ⟨(-17767319825 : ℚ) / 576460752303423488, (8883659911 : ℚ) / 288230376151711744⟩], ![⟨(-177562750117 : ℚ) / 576460752303423488, (177562750477 : ℚ) / 576460752303423488⟩, ⟨(-311204455407 : ℚ) / 1152921504606846976, (311204455409 : ℚ) / 1152921504606846976⟩, ⟨(-291061211437 : ℚ) / 1152921504606846976, (291061211435 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state76, box76⟩

end ABCFlow.Leg4Tangent.Q3
