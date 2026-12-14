/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-479286013199 : ℚ) / 1152921504606846976, (479286015297 : ℚ) / 1152921504606846976⟩, ⟨(-35481627053 : ℚ) / 288230376151711744, (70963254105 : ℚ) / 576460752303423488⟩, ⟨(-14848419591 : ℚ) / 288230376151711744, (59393678367 : ℚ) / 1152921504606846976⟩], ![⟨(-4379721433881 : ℚ) / 1152921504606846976, (4379721436051 : ℚ) / 1152921504606846976⟩, ⟨(-561714550701 : ℚ) / 576460752303423488, (1123429101399 : ℚ) / 1152921504606846976⟩, ⟨(-443816796449 : ℚ) / 1152921504606846976, (443816796449 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state102, box102⟩

end ABCFlow.Leg3Tangent.Q1
