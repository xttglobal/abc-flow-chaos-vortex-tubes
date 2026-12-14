/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-1663736503 : ℚ) / 576460752303423488, (3327473463 : ℚ) / 1152921504606846976⟩, ⟨(-778845763 : ℚ) / 576460752303423488, (389422883 : ℚ) / 288230376151711744⟩, ⟨(-677569185 : ℚ) / 576460752303423488, (677569185 : ℚ) / 576460752303423488⟩], ![⟨(-130192883573 : ℚ) / 1152921504606846976, (32548220517 : ℚ) / 288230376151711744⟩, ⟨(-15689300557 : ℚ) / 1152921504606846976, (7844650273 : ℚ) / 576460752303423488⟩, ⟨(-413315673 : ℚ) / 36028797018963968, (13226101537 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state58, box58⟩

end ABCFlow.N0ReturnTangent.Q3
