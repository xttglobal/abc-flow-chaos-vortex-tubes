/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-26248874437 : ℚ) / 72057594037927936, (419981993439 : ℚ) / 1152921504606846976⟩, ⟨(-17386145779 : ℚ) / 288230376151711744, (69544583103 : ℚ) / 1152921504606846976⟩, ⟨(-40652104057 : ℚ) / 1152921504606846976, (40652104063 : ℚ) / 1152921504606846976⟩], ![⟨(-3679033619985 : ℚ) / 1152921504606846976, (3679033619853 : ℚ) / 1152921504606846976⟩, ⟨(-580898193397 : ℚ) / 1152921504606846976, (290449096703 : ℚ) / 576460752303423488⟩, ⟨(-169038524041 : ℚ) / 576460752303423488, (84519262019 : ℚ) / 288230376151711744⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state91, box91⟩

end ABCFlow.Leg2Tangent.Q2
