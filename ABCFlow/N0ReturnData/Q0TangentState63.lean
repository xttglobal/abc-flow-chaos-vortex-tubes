/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-9425241761 : ℚ) / 1152921504606846976, (9425241649 : ℚ) / 1152921504606846976⟩, ⟨(-855405363 : ℚ) / 144115188075855872, (3421621453 : ℚ) / 576460752303423488⟩, ⟨(-7171649363 : ℚ) / 1152921504606846976, (7171649363 : ℚ) / 1152921504606846976⟩], ![⟨(-201617877417 : ℚ) / 1152921504606846976, (201617877955 : ℚ) / 1152921504606846976⟩, ⟨(-14421511027 : ℚ) / 288230376151711744, (28843022055 : ℚ) / 576460752303423488⟩, ⟨(-59871475067 : ℚ) / 1152921504606846976, (14967868767 : ℚ) / 288230376151711744⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state63, box63⟩

end ABCFlow.N0ReturnTangent.Q0
