/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State189
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box189 : Fin 2 → JetChecker.Box := ![![⟨(-22702341195325 : ℚ) / 1152921504606846976, (5675585300007 : ℚ) / 288230376151711744⟩, ⟨(-2608321831727 : ℚ) / 1152921504606846976, (2608321831735 : ℚ) / 1152921504606846976⟩, ⟨(-385986993227 : ℚ) / 288230376151711744, (1543947972927 : ℚ) / 1152921504606846976⟩], ![⟨(-61922086886463 : ℚ) / 576460752303423488, (123844173768181 : ℚ) / 1152921504606846976⟩, ⟨(-12967618807855 : ℚ) / 1152921504606846976, (12967618807859 : ℚ) / 1152921504606846976⟩, ⟨(-236148927887 : ℚ) / 36028797018963968, (1889191423091 : ℚ) / 288230376151711744⟩]]

def state189 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state189, box189⟩

end ABCFlow.Leg6Tangent.Q1
