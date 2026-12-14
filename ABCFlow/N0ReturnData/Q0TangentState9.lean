/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-95437 : ℚ) / 1152921504606846976, (95435 : ℚ) / 1152921504606846976⟩, ⟨(-88531 : ℚ) / 1152921504606846976, (88527 : ℚ) / 1152921504606846976⟩, ⟨(-64937 : ℚ) / 1152921504606846976, (32469 : ℚ) / 576460752303423488⟩], ![⟨(-22206319 : ℚ) / 1152921504606846976, (22206319 : ℚ) / 1152921504606846976⟩, ⟨(-5175227 : ℚ) / 288230376151711744, (10350453 : ℚ) / 576460752303423488⟩, ⟨(-7610273 : ℚ) / 576460752303423488, (15220545 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state9, box9⟩

end ABCFlow.N0ReturnTangent.Q0
