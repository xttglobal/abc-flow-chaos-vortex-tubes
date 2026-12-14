/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-55662237 : ℚ) / 1152921504606846976, (13915591 : ℚ) / 288230376151711744⟩, ⟨(-7064331 : ℚ) / 576460752303423488, (14128673 : ℚ) / 1152921504606846976⟩, ⟨(-8311473 : ℚ) / 1152921504606846976, (8311473 : ℚ) / 1152921504606846976⟩], ![⟨(-3875852049 : ℚ) / 576460752303423488, (7751704091 : ℚ) / 1152921504606846976⟩, ⟨(-1199431545 : ℚ) / 1152921504606846976, (299857885 : ℚ) / 288230376151711744⟩, ⟨(-206464371 : ℚ) / 576460752303423488, (206464371 : ℚ) / 576460752303423488⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state41, box41⟩

end ABCFlow.Leg2Tangent.Q2
