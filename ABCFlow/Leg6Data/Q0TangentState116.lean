/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-433046486411 : ℚ) / 1152921504606846976, (433046489785 : ℚ) / 1152921504606846976⟩, ⟨(-24133553997 : ℚ) / 1152921504606846976, (12066777107 : ℚ) / 576460752303423488⟩, ⟨(-1343048103 : ℚ) / 576460752303423488, (1343048103 : ℚ) / 576460752303423488⟩], ![⟨(-7007982158689 : ℚ) / 1152921504606846976, (7007982158173 : ℚ) / 1152921504606846976⟩, ⟨(-89284456277 : ℚ) / 288230376151711744, (178568912553 : ℚ) / 576460752303423488⟩, ⟨(-4872572849 : ℚ) / 288230376151711744, (19490291397 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state116, box116⟩

end ABCFlow.Leg6Tangent.Q0
