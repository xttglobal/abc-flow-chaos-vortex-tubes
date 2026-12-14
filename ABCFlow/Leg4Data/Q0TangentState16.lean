/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-165109 : ℚ) / 576460752303423488, (165111 : ℚ) / 576460752303423488⟩, ⟨(-118957 : ℚ) / 576460752303423488, (237909 : ℚ) / 1152921504606846976⟩, ⟨(-85661 : ℚ) / 1152921504606846976, (42829 : ℚ) / 576460752303423488⟩], ![⟨(-47487829 : ℚ) / 576460752303423488, (94975661 : ℚ) / 1152921504606846976⟩, ⟨(-68512199 : ℚ) / 1152921504606846976, (17128049 : ℚ) / 288230376151711744⟩, ⟨(-1536231 : ℚ) / 72057594037927936, (24579695 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state16, box16⟩

end ABCFlow.Leg4Tangent.Q0
