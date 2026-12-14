/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-57567193 : ℚ) / 576460752303423488, (115134489 : ℚ) / 1152921504606846976⟩, ⟨(-24722369 : ℚ) / 1152921504606846976, (12361189 : ℚ) / 576460752303423488⟩, ⟨(-4455431 : ℚ) / 288230376151711744, (17821725 : ℚ) / 1152921504606846976⟩], ![⟨(-101389559 : ℚ) / 9007199254740992, (6488931845 : ℚ) / 576460752303423488⟩, ⟨(-663820631 : ℚ) / 576460752303423488, (663820635 : ℚ) / 576460752303423488⟩, ⟨(-283289009 : ℚ) / 576460752303423488, (566578019 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state44, box44⟩

end ABCFlow.N0ReturnTangent.Q1
