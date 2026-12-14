/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-351722742625 : ℚ) / 1152921504606846976, (10991335723 : ℚ) / 36028797018963968⟩, ⟨(-25423649727 : ℚ) / 72057594037927936, (406778395647 : ℚ) / 1152921504606846976⟩, ⟨(-359244814817 : ℚ) / 1152921504606846976, (359244814793 : ℚ) / 1152921504606846976⟩], ![⟨(-160170440723 : ℚ) / 72057594037927936, (320340881533 : ℚ) / 144115188075855872⟩, ⟨(-2654047687479 : ℚ) / 1152921504606846976, (2654047687467 : ℚ) / 1152921504606846976⟩, ⟨(-564218663569 : ℚ) / 288230376151711744, (564218663575 : ℚ) / 288230376151711744⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state111, box111⟩

end ABCFlow.N0ReturnTangent.Q1
