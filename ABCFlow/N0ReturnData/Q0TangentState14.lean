/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-306443 : ℚ) / 1152921504606846976, (76611 : ℚ) / 288230376151711744⟩, ⟨(-106823 : ℚ) / 576460752303423488, (213645 : ℚ) / 1152921504606846976⟩, ⟨(-108091 : ℚ) / 1152921504606846976, (108091 : ℚ) / 1152921504606846976⟩], ![⟨(-4498947 : ℚ) / 72057594037927936, (71983155 : ℚ) / 1152921504606846976⟩, ⟨(-50319667 : ℚ) / 1152921504606846976, (50319665 : ℚ) / 1152921504606846976⟩, ⟨(-25512305 : ℚ) / 1152921504606846976, (12756153 : ℚ) / 576460752303423488⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state14, box14⟩

end ABCFlow.N0ReturnTangent.Q0
