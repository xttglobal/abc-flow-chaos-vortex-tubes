/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-311025445881 : ℚ) / 1152921504606846976, (19439090453 : ℚ) / 72057594037927936⟩, ⟨(-248083557691 : ℚ) / 1152921504606846976, (62020889419 : ℚ) / 288230376151711744⟩, ⟨(-95922964117 : ℚ) / 576460752303423488, (191845928245 : ℚ) / 1152921504606846976⟩], ![⟨(-2568906852053 : ℚ) / 1152921504606846976, (642226712995 : ℚ) / 288230376151711744⟩, ⟨(-894564515525 : ℚ) / 576460752303423488, (1789129031059 : ℚ) / 1152921504606846976⟩, ⟨(-1309516823553 : ℚ) / 1152921504606846976, (327379205889 : ℚ) / 288230376151711744⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state108, box108⟩

end ABCFlow.Leg2Tangent.Q2
