/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-1401767 : ℚ) / 1152921504606846976, (350439 : ℚ) / 288230376151711744⟩, ⟨(-1122751 : ℚ) / 1152921504606846976, (1122761 : ℚ) / 1152921504606846976⟩, ⟨(-213823 : ℚ) / 1152921504606846976, (106911 : ℚ) / 576460752303423488⟩], ![⟨(-4923287 : ℚ) / 18014398509481984, (315090361 : ℚ) / 1152921504606846976⟩, ⟨(-126029607 : ℚ) / 576460752303423488, (126029603 : ℚ) / 576460752303423488⟩, ⟨(-43779611 : ℚ) / 1152921504606846976, (43779611 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state24, box24⟩

end ABCFlow.N0ReturnTangent.Q3
