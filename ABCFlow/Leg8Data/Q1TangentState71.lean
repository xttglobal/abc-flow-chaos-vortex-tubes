/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-2568517499 : ℚ) / 144115188075855872, (20548140079 : ℚ) / 1152921504606846976⟩, ⟨(-32676280719 : ℚ) / 1152921504606846976, (16338140361 : ℚ) / 576460752303423488⟩, ⟨(-6443773659 : ℚ) / 288230376151711744, (6443773659 : ℚ) / 288230376151711744⟩], ![⟨(-208708040359 : ℚ) / 1152921504606846976, (208708040951 : ℚ) / 1152921504606846976⟩, ⟨(-238571661499 : ℚ) / 1152921504606846976, (238571661501 : ℚ) / 1152921504606846976⟩, ⟨(-186973351881 : ℚ) / 1152921504606846976, (11685834493 : ℚ) / 72057594037927936⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state71, box71⟩

end ABCFlow.Leg8Tangent.Q1
