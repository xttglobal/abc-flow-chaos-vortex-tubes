/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-605509 : ℚ) / 1152921504606846976, (302759 : ℚ) / 576460752303423488⟩, ⟨(-119547 : ℚ) / 288230376151711744, (239087 : ℚ) / 576460752303423488⟩, ⟨(-115133 : ℚ) / 1152921504606846976, (28783 : ℚ) / 288230376151711744⟩], ![⟨(-136866837 : ℚ) / 1152921504606846976, (136866831 : ℚ) / 1152921504606846976⟩, ⟨(-54057817 : ℚ) / 576460752303423488, (108115639 : ℚ) / 1152921504606846976⟩, ⟨(-3177429 : ℚ) / 144115188075855872, (3177429 : ℚ) / 144115188075855872⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state19, box19⟩

end ABCFlow.Leg7Tangent.Q0
