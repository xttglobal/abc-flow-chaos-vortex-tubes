/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State167
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box167 : Fin 2 → JetChecker.Box := ![![⟨(-2167030121419 : ℚ) / 1152921504606846976, (1083515063105 : ℚ) / 576460752303423488⟩, ⟨(-67551107741 : ℚ) / 72057594037927936, (1080817723953 : ℚ) / 1152921504606846976⟩, ⟨(-515097332207 : ℚ) / 1152921504606846976, (257548666107 : ℚ) / 576460752303423488⟩], ![⟨(-20931643276619 : ℚ) / 1152921504606846976, (20931643275777 : ℚ) / 1152921504606846976⟩, ⟨(-1442475798547 : ℚ) / 288230376151711744, (5769903194181 : ℚ) / 1152921504606846976⟩, ⟨(-317479309685 : ℚ) / 144115188075855872, (1269917238739 : ℚ) / 576460752303423488⟩]]

def state167 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state167, box167⟩

end ABCFlow.Leg6Tangent.Q0
