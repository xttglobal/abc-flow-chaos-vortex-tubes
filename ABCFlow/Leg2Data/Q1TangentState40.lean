/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-11181583 : ℚ) / 288230376151711744, (11181567 : ℚ) / 288230376151711744⟩, ⟨(-12201419 : ℚ) / 1152921504606846976, (190647 : ℚ) / 18014398509481984⟩, ⟨(-6671757 : ℚ) / 1152921504606846976, (1667939 : ℚ) / 288230376151711744⟩], ![⟨(-6511798649 : ℚ) / 1152921504606846976, (3255899301 : ℚ) / 576460752303423488⟩, ⟨(-1159179077 : ℚ) / 1152921504606846976, (1159179073 : ℚ) / 1152921504606846976⟩, ⟨(-373726093 : ℚ) / 1152921504606846976, (373726095 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state40, box40⟩

end ABCFlow.Leg2Tangent.Q1
