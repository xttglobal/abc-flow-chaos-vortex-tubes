/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-962992076799 : ℚ) / 1152921504606846976, (481496038689 : ℚ) / 576460752303423488⟩, ⟨(-683561870013 : ℚ) / 1152921504606846976, (683561870039 : ℚ) / 1152921504606846976⟩, ⟨(-144430046299 : ℚ) / 576460752303423488, (288860092613 : ℚ) / 1152921504606846976⟩], ![⟨(-7344998850335 : ℚ) / 1152921504606846976, (3672499425481 : ℚ) / 576460752303423488⟩, ⟨(-5044141867629 : ℚ) / 1152921504606846976, (1261035466907 : ℚ) / 288230376151711744⟩, ⟨(-261699592557 : ℚ) / 144115188075855872, (1046798370231 : ℚ) / 576460752303423488⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state117, box117⟩

end ABCFlow.Leg3Tangent.Q1
