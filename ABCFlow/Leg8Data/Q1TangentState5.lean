/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-11251 : ℚ) / 288230376151711744, (45003 : ℚ) / 1152921504606846976⟩, ⟨(-17527 : ℚ) / 576460752303423488, (35053 : ℚ) / 1152921504606846976⟩, ⟨(-36909 : ℚ) / 1152921504606846976, (9227 : ℚ) / 288230376151711744⟩], ![⟨(-2402293 : ℚ) / 288230376151711744, (9609171 : ℚ) / 1152921504606846976⟩, ⟨(-7523991 : ℚ) / 1152921504606846976, (940499 : ℚ) / 144115188075855872⟩, ⟨(-7930099 : ℚ) / 1152921504606846976, (7930101 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state5, box5⟩

end ABCFlow.Leg8Tangent.Q1
