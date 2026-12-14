/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-355169496443 : ℚ) / 1152921504606846976, (355169496743 : ℚ) / 1152921504606846976⟩, ⟨(-51235533435 : ℚ) / 144115188075855872, (409884267489 : ℚ) / 1152921504606846976⟩, ⟨(-22678278859 : ℚ) / 72057594037927936, (181426230869 : ℚ) / 576460752303423488⟩], ![⟨(-2595361214165 : ℚ) / 1152921504606846976, (2595361213223 : ℚ) / 1152921504606846976⟩, ⟨(-2683373408679 : ℚ) / 1152921504606846976, (2683373408675 : ℚ) / 1152921504606846976⟩, ⟨(-571840970653 : ℚ) / 288230376151711744, (2287363882609 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state111, box111⟩

end ABCFlow.N0ReturnTangent.Q3
