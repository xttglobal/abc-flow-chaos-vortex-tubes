/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-7663 : ℚ) / 144115188075855872, (61305 : ℚ) / 1152921504606846976⟩, ⟨(-3601 : ℚ) / 72057594037927936, (57621 : ℚ) / 1152921504606846976⟩, ⟨(-50545 : ℚ) / 1152921504606846976, (50543 : ℚ) / 1152921504606846976⟩], ![⟨(-13268921 : ℚ) / 1152921504606846976, (3317231 : ℚ) / 288230376151711744⟩, ⟨(-12539773 : ℚ) / 1152921504606846976, (12539775 : ℚ) / 1152921504606846976⟩, ⟨(-5509181 : ℚ) / 576460752303423488, (11018361 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state7, box7⟩

end ABCFlow.Leg8Tangent.Q3
