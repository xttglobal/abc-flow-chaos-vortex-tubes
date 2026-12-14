/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-126125 : ℚ) / 1152921504606846976, (126125 : ℚ) / 1152921504606846976⟩, ⟨(-107813 : ℚ) / 1152921504606846976, (53905 : ℚ) / 576460752303423488⟩, ⟨(-80389 : ℚ) / 1152921504606846976, (40195 : ℚ) / 576460752303423488⟩], ![⟨(-7363147 : ℚ) / 288230376151711744, (7363147 : ℚ) / 288230376151711744⟩, ⟨(-3161029 : ℚ) / 144115188075855872, (25288229 : ℚ) / 1152921504606846976⟩, ⟨(-18908089 : ℚ) / 1152921504606846976, (18908089 : ℚ) / 1152921504606846976⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state10, box10⟩

end ABCFlow.N0ReturnTangent.Q0
