/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-285821554313 : ℚ) / 1152921504606846976, (71455388695 : ℚ) / 288230376151711744⟩, ⟨(-19476837453 : ℚ) / 288230376151711744, (77907349819 : ℚ) / 1152921504606846976⟩, ⟨(-26061569081 : ℚ) / 576460752303423488, (26061569081 : ℚ) / 576460752303423488⟩], ![⟨(-1159441260451 : ℚ) / 576460752303423488, (2318882519433 : ℚ) / 1152921504606846976⟩, ⟨(-9442489403 : ℚ) / 18014398509481984, (75539915223 : ℚ) / 144115188075855872⟩, ⟨(-403892298289 : ℚ) / 1152921504606846976, (201946149145 : ℚ) / 576460752303423488⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state87, box87⟩

end ABCFlow.N0ReturnTangent.Q3
