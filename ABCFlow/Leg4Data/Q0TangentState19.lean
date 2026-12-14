/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-482689 : ℚ) / 1152921504606846976, (241347 : ℚ) / 576460752303423488⟩, ⟨(-193607 : ℚ) / 576460752303423488, (193603 : ℚ) / 576460752303423488⟩, ⟨(-92167 : ℚ) / 1152921504606846976, (92165 : ℚ) / 1152921504606846976⟩], ![⟨(-34354839 : ℚ) / 288230376151711744, (137419357 : ℚ) / 1152921504606846976⟩, ⟨(-110276761 : ℚ) / 1152921504606846976, (55138379 : ℚ) / 576460752303423488⟩, ⟨(-12740641 : ℚ) / 576460752303423488, (25481281 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state19, box19⟩

end ABCFlow.Leg4Tangent.Q0
