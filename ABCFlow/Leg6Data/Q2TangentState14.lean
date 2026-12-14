/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-19139 : ℚ) / 72057594037927936, (306225 : ℚ) / 1152921504606846976⟩, ⟨(-117517 : ℚ) / 288230376151711744, (235033 : ℚ) / 576460752303423488⟩, ⟨(-136685 : ℚ) / 1152921504606846976, (136685 : ℚ) / 1152921504606846976⟩], ![⟨(-3083069 : ℚ) / 1152921504606846976, (3083073 : ℚ) / 1152921504606846976⟩, ⟨(-4693391 : ℚ) / 1152921504606846976, (4693389 : ℚ) / 1152921504606846976⟩, ⟨(-1442865 : ℚ) / 1152921504606846976, (1442865 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state14, box14⟩

end ABCFlow.Leg6Tangent.Q2
