/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State134
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box134 : Fin 2 → JetChecker.Box := ![![⟨(-101629652101 : ℚ) / 288230376151711744, (406518607605 : ℚ) / 1152921504606846976⟩, ⟨(-145953243061 : ℚ) / 1152921504606846976, (145953243059 : ℚ) / 1152921504606846976⟩, ⟨(-91518181339 : ℚ) / 1152921504606846976, (91518181341 : ℚ) / 1152921504606846976⟩], ![⟨(-5604926803045 : ℚ) / 1152921504606846976, (5604926802849 : ℚ) / 1152921504606846976⟩, ⟨(-1160072406769 : ℚ) / 1152921504606846976, (1160072406731 : ℚ) / 1152921504606846976⟩, ⟨(-288322403025 : ℚ) / 576460752303423488, (576644806045 : ℚ) / 1152921504606846976⟩]]

def state134 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state134, box134⟩

end ABCFlow.Leg6Tangent.Q3
