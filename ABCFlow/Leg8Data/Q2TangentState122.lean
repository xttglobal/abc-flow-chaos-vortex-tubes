/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-1795826944663 : ℚ) / 576460752303423488, (3591653888417 : ℚ) / 1152921504606846976⟩, ⟨(-280141846243 : ℚ) / 288230376151711744, (560283692483 : ℚ) / 576460752303423488⟩, ⟨(-189660536657 : ℚ) / 576460752303423488, (379321073307 : ℚ) / 1152921504606846976⟩], ![⟨(-21790845465765 : ℚ) / 1152921504606846976, (2723855683179 : ℚ) / 144115188075855872⟩, ⟨(-3334591023485 : ℚ) / 576460752303423488, (3334591023483 : ℚ) / 576460752303423488⟩, ⟨(-2222471393483 : ℚ) / 1152921504606846976, (2222471393475 : ℚ) / 1152921504606846976⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state122, box122⟩

end ABCFlow.Leg8Tangent.Q2
