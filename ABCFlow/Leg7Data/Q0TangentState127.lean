/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-7507589967391 : ℚ) / 1152921504606846976, (7507589964745 : ℚ) / 1152921504606846976⟩, ⟨(-1108466746525 : ℚ) / 1152921504606846976, (554233373245 : ℚ) / 576460752303423488⟩, ⟨(-352310559893 : ℚ) / 1152921504606846976, (176155279939 : ℚ) / 576460752303423488⟩], ![⟨(-47802480287279 : ℚ) / 1152921504606846976, (47802480287235 : ℚ) / 1152921504606846976⟩, ⟨(-865332397873 : ℚ) / 144115188075855872, (3461329591511 : ℚ) / 576460752303423488⟩, ⟨(-2166407014293 : ℚ) / 1152921504606846976, (2166407014317 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state127, box127⟩

end ABCFlow.Leg7Tangent.Q0
