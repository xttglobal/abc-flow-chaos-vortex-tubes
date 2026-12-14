/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-96737 : ℚ) / 1152921504606846976, (48369 : ℚ) / 576460752303423488⟩, ⟨(-44925 : ℚ) / 576460752303423488, (44925 : ℚ) / 576460752303423488⟩, ⟨(-66513 : ℚ) / 1152921504606846976, (33257 : ℚ) / 576460752303423488⟩], ![⟨(-5475669 : ℚ) / 288230376151711744, (5475669 : ℚ) / 288230376151711744⟩, ⟨(-5105497 : ℚ) / 288230376151711744, (20421991 : ℚ) / 1152921504606846976⟩, ⟨(-15148385 : ℚ) / 1152921504606846976, (15148387 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state9, box9⟩

end ABCFlow.Leg7Tangent.Q2
