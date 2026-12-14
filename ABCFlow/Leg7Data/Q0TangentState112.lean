/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-249300546533 : ℚ) / 576460752303423488, (498601091477 : ℚ) / 1152921504606846976⟩, ⟨(-557857251811 : ℚ) / 1152921504606846976, (278928625903 : ℚ) / 576460752303423488⟩, ⟨(-517231222221 : ℚ) / 1152921504606846976, (64653902775 : ℚ) / 144115188075855872⟩], ![⟨(-3569629822647 : ℚ) / 1152921504606846976, (446203727843 : ℚ) / 144115188075855872⟩, ⟨(-896705505697 : ℚ) / 288230376151711744, (1793411011387 : ℚ) / 576460752303423488⟩, ⟨(-3194086043863 : ℚ) / 1152921504606846976, (798521510975 : ℚ) / 288230376151711744⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state112, box112⟩

end ABCFlow.Leg7Tangent.Q0
