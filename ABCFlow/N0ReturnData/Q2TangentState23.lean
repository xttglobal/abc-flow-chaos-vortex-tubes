/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-1164815 : ℚ) / 1152921504606846976, (145601 : ℚ) / 144115188075855872⟩, ⟨(-14689 : ℚ) / 18014398509481984, (940087 : ℚ) / 1152921504606846976⟩, ⟨(-90055 : ℚ) / 576460752303423488, (90055 : ℚ) / 576460752303423488⟩], ![⟨(-263971741 : ℚ) / 1152921504606846976, (263971743 : ℚ) / 1152921504606846976⟩, ⟨(-213117985 : ℚ) / 1152921504606846976, (53279497 : ℚ) / 288230376151711744⟩, ⟨(-37762981 : ℚ) / 1152921504606846976, (18881491 : ℚ) / 576460752303423488⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state23, box23⟩

end ABCFlow.N0ReturnTangent.Q2
