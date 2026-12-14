/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-126137 : ℚ) / 1152921504606846976, (31533 : ℚ) / 288230376151711744⟩, ⟨(-53905 : ℚ) / 576460752303423488, (53907 : ℚ) / 576460752303423488⟩, ⟨(-80403 : ℚ) / 1152921504606846976, (40201 : ℚ) / 576460752303423488⟩], ![⟨(-920347 : ℚ) / 36028797018963968, (14725553 : ℚ) / 576460752303423488⟩, ⟨(-25284433 : ℚ) / 1152921504606846976, (1580277 : ℚ) / 72057594037927936⟩, ⟨(-9454149 : ℚ) / 576460752303423488, (18908297 : ℚ) / 1152921504606846976⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state10, box10⟩

end ABCFlow.N0ReturnTangent.Q3
