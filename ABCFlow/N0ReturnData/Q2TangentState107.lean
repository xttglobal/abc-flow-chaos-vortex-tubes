/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-93585566079 : ℚ) / 288230376151711744, (93585565631 : ℚ) / 288230376151711744⟩, ⟨(-271365496815 : ℚ) / 1152921504606846976, (135682748411 : ℚ) / 576460752303423488⟩, ⟨(-180691271183 : ℚ) / 1152921504606846976, (180691271181 : ℚ) / 1152921504606846976⟩], ![⟨(-2875483991439 : ℚ) / 1152921504606846976, (2875483992107 : ℚ) / 1152921504606846976⟩, ⟨(-905920820577 : ℚ) / 576460752303423488, (28310025643 : ℚ) / 18014398509481984⟩, ⟨(-1139988014061 : ℚ) / 1152921504606846976, (569994007029 : ℚ) / 576460752303423488⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state107, box107⟩

end ABCFlow.N0ReturnTangent.Q2
