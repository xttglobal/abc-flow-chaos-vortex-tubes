/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-105828179719 : ℚ) / 288230376151711744, (211656359765 : ℚ) / 576460752303423488⟩, ⟨(-77512382015 : ℚ) / 1152921504606846976, (77512382021 : ℚ) / 1152921504606846976⟩, ⟨(-45959486431 : ℚ) / 1152921504606846976, (45959486431 : ℚ) / 1152921504606846976⟩], ![⟨(-3425488892737 : ℚ) / 1152921504606846976, (856372222667 : ℚ) / 288230376151711744⟩, ⟨(-599774652497 : ℚ) / 1152921504606846976, (599774652489 : ℚ) / 1152921504606846976⟩, ⟨(-177285036029 : ℚ) / 576460752303423488, (177285036029 : ℚ) / 576460752303423488⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state90, box90⟩

end ABCFlow.N0ReturnTangent.Q3
