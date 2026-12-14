/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State29
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-24937539 : ℚ) / 576460752303423488, (12468767 : ℚ) / 288230376151711744⟩, ⟨(-35708633 : ℚ) / 1152921504606846976, (8927155 : ℚ) / 288230376151711744⟩, ⟨(-4221697 : ℚ) / 576460752303423488, (8443393 : ℚ) / 1152921504606846976⟩], ![⟨(-11929563489 : ℚ) / 1152921504606846976, (11929563465 : ℚ) / 1152921504606846976⟩, ⟨(-8227431175 : ℚ) / 1152921504606846976, (32138403 : ℚ) / 4503599627370496⟩, ⟨(-1531238355 : ℚ) / 1152921504606846976, (765619177 : ℚ) / 576460752303423488⟩]]

def state29 : QuadraticTangentState := ⟨M0QuadraticTrace.state29, box29⟩

end ABCFlow.M0QuadraticTangentTrace
