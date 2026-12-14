/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-168860262817 : ℚ) / 1152921504606846976, (168860264485 : ℚ) / 1152921504606846976⟩, ⟨(-15476891135 : ℚ) / 576460752303423488, (30953782653 : ℚ) / 1152921504606846976⟩, ⟨(-506252353 : ℚ) / 1152921504606846976, (506252353 : ℚ) / 1152921504606846976⟩], ![⟨(-171840689603 : ℚ) / 72057594037927936, (2749451034647 : ℚ) / 1152921504606846976⟩, ⟨(-15346161195 : ℚ) / 36028797018963968, (491077158447 : ℚ) / 1152921504606846976⟩, ⟨(-5201932507 : ℚ) / 1152921504606846976, (1300483127 : ℚ) / 288230376151711744⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state110, box110⟩

end ABCFlow.Leg6Tangent.Q2
