/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-66154582283 : ℚ) / 144115188075855872, (264618329827 : ℚ) / 576460752303423488⟩, ⟨(-19750063843 : ℚ) / 288230376151711744, (19750063847 : ℚ) / 288230376151711744⟩, ⟨(-47387289803 : ℚ) / 1152921504606846976, (47387289795 : ℚ) / 1152921504606846976⟩], ![⟨(-133367418567 : ℚ) / 36028797018963968, (4267757396035 : ℚ) / 1152921504606846976⟩, ⟨(-607446069763 : ℚ) / 1152921504606846976, (151861517437 : ℚ) / 288230376151711744⟩, ⟨(-362224782997 : ℚ) / 1152921504606846976, (362224783007 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state92, box92⟩

end ABCFlow.N0ReturnTangent.Q1
