/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-8708552113 : ℚ) / 1152921504606846976, (544284507 : ℚ) / 72057594037927936⟩, ⟨(-5497408573 : ℚ) / 576460752303423488, (10994817243 : ℚ) / 1152921504606846976⟩, ⟨(-396411839 : ℚ) / 1152921504606846976, (396411837 : ℚ) / 1152921504606846976⟩], ![⟨(-157947698225 : ℚ) / 1152921504606846976, (78973849049 : ℚ) / 576460752303423488⟩, ⟨(-10986887471 : ℚ) / 72057594037927936, (175790199471 : ℚ) / 1152921504606846976⟩, ⟨(-1591530831 : ℚ) / 288230376151711744, (6366123327 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state93, box93⟩

end ABCFlow.Leg6Tangent.Q1
