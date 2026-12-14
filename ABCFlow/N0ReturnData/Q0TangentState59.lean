/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-2104093253 : ℚ) / 576460752303423488, (4208186407 : ℚ) / 1152921504606846976⟩, ⟨(-260079977 : ℚ) / 144115188075855872, (260079977 : ℚ) / 144115188075855872⟩, ⟨(-491071971 : ℚ) / 288230376151711744, (491071971 : ℚ) / 288230376151711744⟩], ![⟨(-147241352883 : ℚ) / 1152921504606846976, (73620676683 : ℚ) / 576460752303423488⟩, ⟨(-5070150183 : ℚ) / 288230376151711744, (633768773 : ℚ) / 36028797018963968⟩, ⟨(-4678340891 : ℚ) / 288230376151711744, (4678340891 : ℚ) / 288230376151711744⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state59, box59⟩

end ABCFlow.N0ReturnTangent.Q0
