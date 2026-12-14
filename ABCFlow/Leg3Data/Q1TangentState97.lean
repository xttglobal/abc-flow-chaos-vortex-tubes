/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-296427918981 : ℚ) / 576460752303423488, (296427920351 : ℚ) / 576460752303423488⟩, ⟨(-35554809117 : ℚ) / 576460752303423488, (71109618233 : ℚ) / 1152921504606846976⟩, ⟨(-51781290169 : ℚ) / 1152921504606846976, (25890645087 : ℚ) / 576460752303423488⟩], ![⟨(-5504203774617 : ℚ) / 1152921504606846976, (688025472181 : ℚ) / 144115188075855872⟩, ⟨(-605216455025 : ℚ) / 1152921504606846976, (605216455025 : ℚ) / 1152921504606846976⟩, ⟨(-430595080615 : ℚ) / 1152921504606846976, (215297540307 : ℚ) / 576460752303423488⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state97, box97⟩

end ABCFlow.Leg3Tangent.Q1
