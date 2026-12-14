/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-24648199 : ℚ) / 1152921504606846976, (24648197 : ℚ) / 1152921504606846976⟩, ⟨(-8691707 : ℚ) / 1152921504606846976, (4345853 : ℚ) / 576460752303423488⟩, ⟨(-3755715 : ℚ) / 1152921504606846976, (938929 : ℚ) / 288230376151711744⟩], ![⟨(-3802863063 : ℚ) / 1152921504606846976, (3802863081 : ℚ) / 1152921504606846976⟩, ⟨(-516839267 : ℚ) / 576460752303423488, (258419635 : ℚ) / 288230376151711744⟩, ⟨(-276244103 : ℚ) / 1152921504606846976, (276244101 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state37, box37⟩

end ABCFlow.N0ReturnTangent.Q0
