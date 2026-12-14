/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-621104751141 : ℚ) / 1152921504606846976, (621104749583 : ℚ) / 1152921504606846976⟩, ⟨(-68445521437 : ℚ) / 1152921504606846976, (68445521435 : ℚ) / 1152921504606846976⟩, ⟨(-49026583361 : ℚ) / 1152921504606846976, (766040365 : ℚ) / 18014398509481984⟩], ![⟨(-9627872848135 : ℚ) / 1152921504606846976, (2406968211931 : ℚ) / 288230376151711744⟩, ⟨(-290253295091 : ℚ) / 576460752303423488, (290253295079 : ℚ) / 576460752303423488⟩, ⟨(-155743473417 : ℚ) / 576460752303423488, (19467934177 : ℚ) / 72057594037927936⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state128, box128⟩

end ABCFlow.Leg6Tangent.Q3
