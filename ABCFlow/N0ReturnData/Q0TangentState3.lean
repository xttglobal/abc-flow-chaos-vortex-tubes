/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-22465 : ℚ) / 1152921504606846976, (351 : ℚ) / 18014398509481984⟩, ⟨(-20325 : ℚ) / 1152921504606846976, (20325 : ℚ) / 1152921504606846976⟩, ⟨(-9181 : ℚ) / 576460752303423488, (9181 : ℚ) / 576460752303423488⟩], ![⟨(-312745 : ℚ) / 72057594037927936, (5003919 : ℚ) / 1152921504606846976⟩, ⟨(-1135687 : ℚ) / 288230376151711744, (4542747 : ℚ) / 1152921504606846976⟩, ⟨(-2052363 : ℚ) / 576460752303423488, (4104725 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state3, box3⟩

end ABCFlow.N0ReturnTangent.Q0
