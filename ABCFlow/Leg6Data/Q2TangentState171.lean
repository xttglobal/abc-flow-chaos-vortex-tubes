/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State171
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box171 : Fin 2 → JetChecker.Box := ![![⟨(-1662386208217 : ℚ) / 1152921504606846976, (831193106029 : ℚ) / 576460752303423488⟩, ⟨(-37263968517 : ℚ) / 36028797018963968, (596223496311 : ℚ) / 576460752303423488⟩, ⟨(-571251423365 : ℚ) / 576460752303423488, (571251423351 : ℚ) / 576460752303423488⟩], ![⟨(-7379160331553 : ℚ) / 576460752303423488, (7379160332715 : ℚ) / 576460752303423488⟩, ⟨(-12338327391 : ℚ) / 2251799813685248, (1579305906061 : ℚ) / 288230376151711744⟩, ⟨(-5629674586485 : ℚ) / 1152921504606846976, (2814837293241 : ℚ) / 576460752303423488⟩]]

def state171 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state171, box171⟩

end ABCFlow.Leg6Tangent.Q2
