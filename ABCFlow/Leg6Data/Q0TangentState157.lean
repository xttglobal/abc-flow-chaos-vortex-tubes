/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State157
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box157 : Fin 2 → JetChecker.Box := ![![⟨(-4259790678405 : ℚ) / 1152921504606846976, (4259790688865 : ℚ) / 1152921504606846976⟩, ⟨(-85341868269 : ℚ) / 288230376151711744, (170683736569 : ℚ) / 576460752303423488⟩, ⟨(-229872953139 : ℚ) / 1152921504606846976, (229872953145 : ℚ) / 1152921504606846976⟩], ![⟨(-43494057828589 : ℚ) / 1152921504606846976, (43494057826747 : ℚ) / 1152921504606846976⟩, ⟨(-1028203085915 : ℚ) / 576460752303423488, (1028203085913 : ℚ) / 576460752303423488⟩, ⟨(-1297283953797 : ℚ) / 1152921504606846976, (1297283953793 : ℚ) / 1152921504606846976⟩]]

def state157 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state157, box157⟩

end ABCFlow.Leg6Tangent.Q0
