/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-6634189169 : ℚ) / 1152921504606846976, (829273773 : ℚ) / 144115188075855872⟩, ⟨(-1767878569 : ℚ) / 576460752303423488, (441969643 : ℚ) / 144115188075855872⟩, ⟨(-4167098133 : ℚ) / 1152921504606846976, (4167098131 : ℚ) / 1152921504606846976⟩], ![⟨(-180664251643 : ℚ) / 1152921504606846976, (180664252979 : ℚ) / 1152921504606846976⟩, ⟨(-1997821543 : ℚ) / 72057594037927936, (31965144691 : ℚ) / 1152921504606846976⟩, ⟨(-37013944163 : ℚ) / 1152921504606846976, (37013944163 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state61, box61⟩

end ABCFlow.N0ReturnTangent.Q1
