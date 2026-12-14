/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-1660053207 : ℚ) / 576460752303423488, (1660053623 : ℚ) / 576460752303423488⟩, ⟨(-194274729 : ℚ) / 144115188075855872, (97137365 : ℚ) / 72057594037927936⟩, ⟨(-1353887791 : ℚ) / 1152921504606846976, (338471947 : ℚ) / 288230376151711744⟩], ![⟨(-129882783539 : ℚ) / 1152921504606846976, (64941392317 : ℚ) / 576460752303423488⟩, ⟨(-3905349795 : ℚ) / 288230376151711744, (976337449 : ℚ) / 72057594037927936⟩, ⟨(-13186300031 : ℚ) / 1152921504606846976, (13186300031 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state58, box58⟩

end ABCFlow.N0ReturnTangent.Q1
