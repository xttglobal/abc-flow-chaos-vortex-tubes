/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-13064440617 : ℚ) / 36028797018963968, (104515524899 : ℚ) / 288230376151711744⟩, ⟨(-76267949351 : ℚ) / 1152921504606846976, (76267949355 : ℚ) / 1152921504606846976⟩, ⟨(-45251964365 : ℚ) / 1152921504606846976, (5656495545 : ℚ) / 144115188075855872⟩], ![⟨(-843027612641 : ℚ) / 288230376151711744, (843027612791 : ℚ) / 288230376151711744⟩, ⟨(-293945022675 : ℚ) / 576460752303423488, (146972511337 : ℚ) / 288230376151711744⟩, ⟨(-347761967741 : ℚ) / 1152921504606846976, (173880983871 : ℚ) / 576460752303423488⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state90, box90⟩

end ABCFlow.N0ReturnTangent.Q0
