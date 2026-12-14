/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-48369 : ℚ) / 576460752303423488, (3023 : ℚ) / 36028797018963968⟩, ⟨(-89849 : ℚ) / 1152921504606846976, (44923 : ℚ) / 576460752303423488⟩, ⟨(-66509 : ℚ) / 1152921504606846976, (16627 : ℚ) / 288230376151711744⟩], ![⟨(-10951587 : ℚ) / 576460752303423488, (5475793 : ℚ) / 288230376151711744⟩, ⟨(-20422677 : ℚ) / 1152921504606846976, (5105669 : ℚ) / 288230376151711744⟩, ⟨(-15147873 : ℚ) / 1152921504606846976, (15147873 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state9, box9⟩

end ABCFlow.Leg7Tangent.Q1
