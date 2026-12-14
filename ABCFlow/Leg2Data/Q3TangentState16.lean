/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-189413 : ℚ) / 576460752303423488, (47353 : ℚ) / 144115188075855872⟩, ⟨(-136421 : ℚ) / 576460752303423488, (68211 : ℚ) / 288230376151711744⟩, ⟨(-98327 : ℚ) / 1152921504606846976, (98327 : ℚ) / 1152921504606846976⟩], ![⟨(-47755217 : ℚ) / 576460752303423488, (95510431 : ℚ) / 1152921504606846976⟩, ⟨(-34442157 : ℚ) / 576460752303423488, (68884311 : ℚ) / 1152921504606846976⟩, ⟨(-12371965 : ℚ) / 576460752303423488, (24743931 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state16, box16⟩

end ABCFlow.Leg2Tangent.Q3
