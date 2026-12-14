/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State148
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box148 : Fin 2 → JetChecker.Box := ![![⟨(-1813352862145 : ℚ) / 1152921504606846976, (906676430137 : ℚ) / 576460752303423488⟩, ⟨(-285063403137 : ℚ) / 1152921504606846976, (71265850785 : ℚ) / 288230376151711744⟩, ⟨(-145556565419 : ℚ) / 1152921504606846976, (72778282713 : ℚ) / 576460752303423488⟩], ![⟨(-4767805255395 : ℚ) / 288230376151711744, (19071221021167 : ℚ) / 1152921504606846976⟩, ⟨(-929536027693 : ℚ) / 576460752303423488, (929536027683 : ℚ) / 576460752303423488⟩, ⟨(-909740738091 : ℚ) / 1152921504606846976, (113717592261 : ℚ) / 144115188075855872⟩]]

def state148 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state148, box148⟩

end ABCFlow.Leg6Tangent.Q3
