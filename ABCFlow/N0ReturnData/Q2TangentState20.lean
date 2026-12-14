/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-695305 : ℚ) / 1152921504606846976, (695301 : ℚ) / 1152921504606846976⟩, ⟨(-563833 : ℚ) / 1152921504606846976, (140957 : ℚ) / 288230376151711744⟩, ⟨(-123155 : ℚ) / 1152921504606846976, (123155 : ℚ) / 1152921504606846976⟩], ![⟨(-160631839 : ℚ) / 1152921504606846976, (160631839 : ℚ) / 1152921504606846976⟩, ⟨(-130353095 : ℚ) / 1152921504606846976, (65176549 : ℚ) / 576460752303423488⟩, ⟨(-6830347 : ℚ) / 288230376151711744, (27321389 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state20, box20⟩

end ABCFlow.N0ReturnTangent.Q2
