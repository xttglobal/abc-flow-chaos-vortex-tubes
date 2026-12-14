/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-13027550587 : ℚ) / 576460752303423488, (26055101387 : ℚ) / 1152921504606846976⟩, ⟨(-34868927605 : ℚ) / 1152921504606846976, (34868927621 : ℚ) / 1152921504606846976⟩, ⟨(-1665104121 : ℚ) / 72057594037927936, (13320832967 : ℚ) / 576460752303423488⟩], ![⟨(-249552618865 : ℚ) / 1152921504606846976, (62388154543 : ℚ) / 288230376151711744⟩, ⟨(-136437290131 : ℚ) / 576460752303423488, (136437290121 : ℚ) / 576460752303423488⟩, ⟨(-207191018973 : ℚ) / 1152921504606846976, (207191018973 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state73, box73⟩

end ABCFlow.N0ReturnTangent.Q3
