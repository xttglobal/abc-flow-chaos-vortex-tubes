/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-6619944031 : ℚ) / 1152921504606846976, (413746495 : ℚ) / 72057594037927936⟩, ⟨(-3527526125 : ℚ) / 1152921504606846976, (3527526127 : ℚ) / 1152921504606846976⟩, ⟨(-4159887049 : ℚ) / 1152921504606846976, (2079943525 : ℚ) / 576460752303423488⟩], ![⟨(-22535096867 : ℚ) / 144115188075855872, (180280775475 : ℚ) / 1152921504606846976⟩, ⟨(-31851704993 : ℚ) / 1152921504606846976, (7962926249 : ℚ) / 288230376151711744⟩, ⟨(-9226094171 : ℚ) / 288230376151711744, (36904376685 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state61, box61⟩

end ABCFlow.N0ReturnTangent.Q0
