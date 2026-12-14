/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-2950776789 : ℚ) / 288230376151711744, (11803107657 : ℚ) / 1152921504606846976⟩, ⟨(-707592641 : ℚ) / 72057594037927936, (1415185283 : ℚ) / 144115188075855872⟩, ⟨(-4953143455 : ℚ) / 576460752303423488, (9906286909 : ℚ) / 1152921504606846976⟩], ![⟨(-206811807545 : ℚ) / 1152921504606846976, (206811805897 : ℚ) / 1152921504606846976⟩, ⟨(-91863742585 : ℚ) / 1152921504606846976, (91863742573 : ℚ) / 1152921504606846976⟩, ⟨(-9997098491 : ℚ) / 144115188075855872, (9997098491 : ℚ) / 144115188075855872⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state65, box65⟩

end ABCFlow.N0ReturnTangent.Q3
