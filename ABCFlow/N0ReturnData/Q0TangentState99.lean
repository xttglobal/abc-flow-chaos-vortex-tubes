/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-706234855117 : ℚ) / 1152921504606846976, (706234854889 : ℚ) / 1152921504606846976⟩, ⟨(-25140645639 : ℚ) / 288230376151711744, (100562582561 : ℚ) / 1152921504606846976⟩, ⟨(-67701577881 : ℚ) / 1152921504606846976, (33850788937 : ℚ) / 576460752303423488⟩], ![⟨(-1404304638561 : ℚ) / 288230376151711744, (2808609277593 : ℚ) / 576460752303423488⟩, ⟨(-356643366505 : ℚ) / 576460752303423488, (178321683253 : ℚ) / 288230376151711744⟩, ⟨(-230058499105 : ℚ) / 576460752303423488, (460116998213 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state99, box99⟩

end ABCFlow.N0ReturnTangent.Q0
