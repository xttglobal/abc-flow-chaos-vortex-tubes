/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-893503490773 : ℚ) / 576460752303423488, (893503490633 : ℚ) / 576460752303423488⟩, ⟨(-560903820149 : ℚ) / 576460752303423488, (1121807640283 : ℚ) / 1152921504606846976⟩, ⟨(-108599497571 : ℚ) / 288230376151711744, (217198995135 : ℚ) / 576460752303423488⟩], ![⟨(-10898186973989 : ℚ) / 1152921504606846976, (5449093487795 : ℚ) / 576460752303423488⟩, ⟨(-6666117592741 : ℚ) / 1152921504606846976, (6666117592759 : ℚ) / 1152921504606846976⟩, ⟨(-2538040478647 : ℚ) / 1152921504606846976, (1269020239327 : ℚ) / 576460752303423488⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state118, box118⟩

end ABCFlow.Leg8Tangent.Q0
