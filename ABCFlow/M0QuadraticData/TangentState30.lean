/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State30
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-61280369 : ℚ) / 1152921504606846976, (61280357 : ℚ) / 1152921504606846976⟩, ⟨(-42138241 : ℚ) / 1152921504606846976, (21069113 : ℚ) / 576460752303423488⟩, ⟨(-5314351 : ℚ) / 576460752303423488, (10628701 : ℚ) / 1152921504606846976⟩], ![⟨(-14266096615 : ℚ) / 1152921504606846976, (14266096589 : ℚ) / 1152921504606846976⟩, ⟨(-2328209397 : ℚ) / 288230376151711744, (9312837581 : ℚ) / 1152921504606846976⟩, ⟨(-447476411 : ℚ) / 288230376151711744, (447476411 : ℚ) / 288230376151711744⟩]]

def state30 : QuadraticTangentState := ⟨M0QuadraticTrace.state30, box30⟩

end ABCFlow.M0QuadraticTangentTrace
