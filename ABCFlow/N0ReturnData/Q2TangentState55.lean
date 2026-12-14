/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-95780971 : ℚ) / 72057594037927936, (191561777 : ℚ) / 144115188075855872⟩, ⟨(-17054091 : ℚ) / 36028797018963968, (545730901 : ℚ) / 1152921504606846976⟩, ⟨(-110627445 : ℚ) / 288230376151711744, (110627445 : ℚ) / 288230376151711744⟩], ![⟨(-82834300449 : ℚ) / 1152921504606846976, (41417150465 : ℚ) / 576460752303423488⟩, ⟨(-6490677089 : ℚ) / 1152921504606846976, (6490677091 : ℚ) / 1152921504606846976⟩, ⟨(-4790129863 : ℚ) / 1152921504606846976, (4790129863 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state55, box55⟩

end ABCFlow.N0ReturnTangent.Q2
