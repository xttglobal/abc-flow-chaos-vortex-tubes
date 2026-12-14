/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-70883 : ℚ) / 1152921504606846976, (35441 : ℚ) / 576460752303423488⟩, ⟨(-17671 : ℚ) / 288230376151711744, (70681 : ℚ) / 1152921504606846976⟩, ⟨(-50905 : ℚ) / 1152921504606846976, (25453 : ℚ) / 576460752303423488⟩], ![⟨(-16418647 : ℚ) / 1152921504606846976, (8209323 : ℚ) / 576460752303423488⟩, ⟨(-8230479 : ℚ) / 576460752303423488, (4115239 : ℚ) / 288230376151711744⟩, ⟨(-11878353 : ℚ) / 1152921504606846976, (11878353 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state8, box8⟩

end ABCFlow.N0ReturnTangent.Q0
