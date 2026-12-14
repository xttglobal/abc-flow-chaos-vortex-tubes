/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State157
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box157 : Fin 2 → JetChecker.Box := ![![⟨(-4285819576413 : ℚ) / 1152921504606846976, (4285819589673 : ℚ) / 1152921504606846976⟩, ⟨(-343144901643 : ℚ) / 1152921504606846976, (171572450849 : ℚ) / 576460752303423488⟩, ⟨(-28898059829 : ℚ) / 144115188075855872, (115592239313 : ℚ) / 576460752303423488⟩], ![⟨(-43808794955133 : ℚ) / 1152921504606846976, (43808794963155 : ℚ) / 1152921504606846976⟩, ⟨(-64784823959 : ℚ) / 36028797018963968, (2073114366723 : ℚ) / 1152921504606846976⟩, ⟨(-327175251423 : ℚ) / 288230376151711744, (654350502847 : ℚ) / 576460752303423488⟩]]

def state157 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state157, box157⟩

end ABCFlow.Leg6Tangent.Q2
