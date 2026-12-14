/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-5334338181 : ℚ) / 1152921504606846976, (333395997 : ℚ) / 72057594037927936⟩, ⟨(-2769599675 : ℚ) / 1152921504606846976, (2769599667 : ℚ) / 1152921504606846976⟩, ⟨(-2901859301 : ℚ) / 1152921504606846976, (2901859301 : ℚ) / 1152921504606846976⟩], ![⟨(-165087478533 : ℚ) / 1152921504606846976, (10317967459 : ℚ) / 72057594037927936⟩, ⟨(-1627427175 : ℚ) / 72057594037927936, (13019417401 : ℚ) / 576460752303423488⟩, ⟨(-26781450049 : ℚ) / 1152921504606846976, (26781450051 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state60, box60⟩

end ABCFlow.N0ReturnTangent.Q2
