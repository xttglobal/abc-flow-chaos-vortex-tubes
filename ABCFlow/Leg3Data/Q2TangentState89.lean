/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-73854050111 : ℚ) / 288230376151711744, (147708099133 : ℚ) / 576460752303423488⟩, ⟨(-62853331339 : ℚ) / 1152921504606846976, (62853331333 : ℚ) / 1152921504606846976⟩, ⟨(-38157504391 : ℚ) / 1152921504606846976, (38157504393 : ℚ) / 1152921504606846976⟩], ![⟨(-2769620131037 : ℚ) / 1152921504606846976, (2769620131271 : ℚ) / 1152921504606846976⟩, ⟨(-280854897899 : ℚ) / 576460752303423488, (561709795791 : ℚ) / 1152921504606846976⟩, ⟨(-340321246723 : ℚ) / 1152921504606846976, (340321246725 : ℚ) / 1152921504606846976⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state89, box89⟩

end ABCFlow.Leg3Tangent.Q2
