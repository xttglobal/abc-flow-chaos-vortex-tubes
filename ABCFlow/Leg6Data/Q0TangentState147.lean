/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State147
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box147 : Fin 2 → JetChecker.Box := ![![⟨(-792943435531 : ℚ) / 576460752303423488, (792943437625 : ℚ) / 576460752303423488⟩, ⟨(-35165169333 : ℚ) / 144115188075855872, (281321354755 : ℚ) / 1152921504606846976⟩, ⟨(-77184371245 : ℚ) / 576460752303423488, (77184371249 : ℚ) / 576460752303423488⟩], ![⟨(-16745569395551 : ℚ) / 1152921504606846976, (16745569394811 : ℚ) / 1152921504606846976⟩, ⟨(-458962907403 : ℚ) / 288230376151711744, (229481453701 : ℚ) / 144115188075855872⟩, ⟨(-240952606079 : ℚ) / 288230376151711744, (481905212157 : ℚ) / 576460752303423488⟩]]

def state147 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state147, box147⟩

end ABCFlow.Leg6Tangent.Q0
