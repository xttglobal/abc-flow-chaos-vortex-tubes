/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-3814623 : ℚ) / 1152921504606846976, (953655 : ℚ) / 288230376151711744⟩, ⟨(-1353021 : ℚ) / 576460752303423488, (1353031 : ℚ) / 576460752303423488⟩, ⟨(-314297 : ℚ) / 576460752303423488, (39287 : ℚ) / 72057594037927936⟩], ![⟨(-786088375 : ℚ) / 1152921504606846976, (786088359 : ℚ) / 1152921504606846976⟩, ⟨(-536739563 : ℚ) / 1152921504606846976, (268369775 : ℚ) / 576460752303423488⟩, ⟨(-97514417 : ℚ) / 1152921504606846976, (97514417 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state29, box29⟩

end ABCFlow.N0ReturnTangent.Q3
