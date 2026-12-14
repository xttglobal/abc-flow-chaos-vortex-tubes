/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-102249 : ℚ) / 1152921504606846976, (102253 : ℚ) / 1152921504606846976⟩, ⟨(-43693 : ℚ) / 576460752303423488, (87383 : ℚ) / 1152921504606846976⟩, ⟨(-65169 : ℚ) / 1152921504606846976, (65167 : ℚ) / 1152921504606846976⟩], ![⟨(-7322941 : ℚ) / 288230376151711744, (7322941 : ℚ) / 288230376151711744⟩, ⟨(-6285489 : ℚ) / 288230376151711744, (25141955 : ℚ) / 1152921504606846976⟩, ⟨(-4700287 : ℚ) / 288230376151711744, (18801149 : ℚ) / 1152921504606846976⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state10, box10⟩

end ABCFlow.Leg4Tangent.Q0
