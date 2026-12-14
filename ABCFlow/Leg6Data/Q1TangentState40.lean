/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-110958851 : ℚ) / 1152921504606846976, (110958845 : ℚ) / 1152921504606846976⟩, ⟨(-36071831 : ℚ) / 576460752303423488, (72143651 : ℚ) / 1152921504606846976⟩, ⟨(-56367185 : ℚ) / 1152921504606846976, (56367185 : ℚ) / 1152921504606846976⟩], ![⟨(-3190786461 : ℚ) / 1152921504606846976, (1595393223 : ℚ) / 576460752303423488⟩, ⟨(-534373921 : ℚ) / 288230376151711744, (2137495725 : ℚ) / 1152921504606846976⟩, ⟨(-436048501 : ℚ) / 288230376151711744, (872097003 : ℚ) / 576460752303423488⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state40, box40⟩

end ABCFlow.Leg6Tangent.Q1
