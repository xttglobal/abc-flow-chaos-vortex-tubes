/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-258578526239 : ℚ) / 576460752303423488, (517157050605 : ℚ) / 1152921504606846976⟩, ⟨(-69555484519 : ℚ) / 1152921504606846976, (2173608891 : ℚ) / 36028797018963968⟩, ⟨(-22209038865 : ℚ) / 576460752303423488, (22209038867 : ℚ) / 576460752303423488⟩], ![⟨(-4519186899053 : ℚ) / 1152921504606846976, (4519186897745 : ℚ) / 1152921504606846976⟩, ⟨(-576977610139 : ℚ) / 1152921504606846976, (36061100633 : ℚ) / 72057594037927936⟩, ⟨(-91366172647 : ℚ) / 288230376151711744, (11420771581 : ℚ) / 36028797018963968⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state93, box93⟩

end ABCFlow.Leg2Tangent.Q1
