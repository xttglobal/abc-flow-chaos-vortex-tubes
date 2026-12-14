/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-4006677903 : ℚ) / 288230376151711744, (16026711313 : ℚ) / 1152921504606846976⟩, ⟨(-6332803479 : ℚ) / 288230376151711744, (12665606953 : ℚ) / 576460752303423488⟩, ⟨(-19916216295 : ℚ) / 1152921504606846976, (9958108149 : ℚ) / 576460752303423488⟩], ![⟨(-191706288803 : ℚ) / 1152921504606846976, (23963286127 : ℚ) / 144115188075855872⟩, ⟨(-53581705789 : ℚ) / 288230376151711744, (214326823147 : ℚ) / 1152921504606846976⟩, ⟨(-167383244197 : ℚ) / 1152921504606846976, (83691622101 : ℚ) / 576460752303423488⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state71, box71⟩

end ABCFlow.Leg2Tangent.Q0
