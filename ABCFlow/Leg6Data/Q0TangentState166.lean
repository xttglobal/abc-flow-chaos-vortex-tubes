/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State166
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box166 : Fin 2 → JetChecker.Box := ![![⟨(-149794815963 : ℚ) / 72057594037927936, (2396717060823 : ℚ) / 1152921504606846976⟩, ⟨(-504992178009 : ℚ) / 576460752303423488, (1009984356113 : ℚ) / 1152921504606846976⟩, ⟨(-110171861445 : ℚ) / 288230376151711744, (220343722893 : ℚ) / 576460752303423488⟩], ![⟨(-11699166105075 : ℚ) / 576460752303423488, (23398332209197 : ℚ) / 1152921504606846976⟩, ⟨(-2709667335969 : ℚ) / 576460752303423488, (5419334671931 : ℚ) / 1152921504606846976⟩, ⟨(-272280904939 : ℚ) / 144115188075855872, (2178247239511 : ℚ) / 1152921504606846976⟩]]

def state166 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state166, box166⟩

end ABCFlow.Leg6Tangent.Q0
