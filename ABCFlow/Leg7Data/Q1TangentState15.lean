/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-363221 : ℚ) / 1152921504606846976, (181609 : ℚ) / 576460752303423488⟩, ⟨(-251111 : ℚ) / 1152921504606846976, (251103 : ℚ) / 1152921504606846976⟩, ⟨(-107469 : ℚ) / 1152921504606846976, (107465 : ℚ) / 1152921504606846976⟩], ![⟨(-82847531 : ℚ) / 1152921504606846976, (41423767 : ℚ) / 576460752303423488⟩, ⟨(-57380223 : ℚ) / 1152921504606846976, (28690111 : ℚ) / 576460752303423488⟩, ⟨(-6143963 : ℚ) / 288230376151711744, (12287925 : ℚ) / 576460752303423488⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state15, box15⟩

end ABCFlow.Leg7Tangent.Q1
