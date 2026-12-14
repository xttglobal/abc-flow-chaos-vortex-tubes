/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-33031 : ℚ) / 1152921504606846976, (33031 : ℚ) / 1152921504606846976⟩, ⟨(-6871 : ℚ) / 288230376151711744, (6871 : ℚ) / 288230376151711744⟩, ⟨(-26465 : ℚ) / 1152921504606846976, (26465 : ℚ) / 1152921504606846976⟩], ![⟨(-1859489 : ℚ) / 288230376151711744, (7437959 : ℚ) / 1152921504606846976⟩, ⟨(-3108659 : ℚ) / 576460752303423488, (3108659 : ℚ) / 576460752303423488⟩, ⟨(-1497747 : ℚ) / 288230376151711744, (1497747 : ℚ) / 288230376151711744⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state4, box4⟩

end ABCFlow.N0ReturnTangent.Q2
