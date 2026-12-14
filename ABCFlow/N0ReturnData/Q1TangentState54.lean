/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-295164235 : ℚ) / 288230376151711744, (36895545 : ℚ) / 36028797018963968⟩, ⟨(-378951493 : ℚ) / 1152921504606846976, (94737875 : ℚ) / 288230376151711744⟩, ⟨(-159146957 : ℚ) / 576460752303423488, (159146957 : ℚ) / 576460752303423488⟩], ![⟨(-70295504821 : ℚ) / 1152921504606846976, (35147752739 : ℚ) / 576460752303423488⟩, ⟨(-306886955 : ℚ) / 72057594037927936, (4910191285 : ℚ) / 1152921504606846976⟩, ⟨(-3625722877 : ℚ) / 1152921504606846976, (3625722877 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state54, box54⟩

end ABCFlow.N0ReturnTangent.Q1
