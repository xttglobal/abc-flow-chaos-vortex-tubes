/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-87173029 : ℚ) / 288230376151711744, (174346045 : ℚ) / 576460752303423488⟩, ⟨(-76311145 : ℚ) / 1152921504606846976, (9538893 : ℚ) / 144115188075855872⟩, ⟨(-32673599 : ℚ) / 576460752303423488, (510525 : ℚ) / 9007199254740992⟩], ![⟨(-30252512853 : ℚ) / 1152921504606846976, (1890782061 : ℚ) / 72057594037927936⟩, ⟨(-1913426801 : ℚ) / 1152921504606846976, (1913426807 : ℚ) / 1152921504606846976⟩, ⟨(-1127713699 : ℚ) / 1152921504606846976, (1127713699 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state49, box49⟩

end ABCFlow.N0ReturnTangent.Q0
