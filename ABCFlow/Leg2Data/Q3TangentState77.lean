/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-25651003685 : ℚ) / 576460752303423488, (25651003685 : ℚ) / 576460752303423488⟩, ⟨(-8241876503 : ℚ) / 288230376151711744, (16483753007 : ℚ) / 576460752303423488⟩, ⟨(-42763108885 : ℚ) / 1152921504606846976, (42763108889 : ℚ) / 1152921504606846976⟩], ![⟨(-117736430005 : ℚ) / 288230376151711744, (470945719541 : ℚ) / 1152921504606846976⟩, ⟨(-278511294415 : ℚ) / 1152921504606846976, (17406955901 : ℚ) / 72057594037927936⟩, ⟨(-359622902447 : ℚ) / 1152921504606846976, (179811451219 : ℚ) / 576460752303423488⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state77, box77⟩

end ABCFlow.Leg2Tangent.Q3
