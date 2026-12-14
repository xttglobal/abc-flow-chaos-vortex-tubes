/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-5766671979297 : ℚ) / 1152921504606846976, (5766671976957 : ℚ) / 1152921504606846976⟩, ⟨(-744755309189 : ℚ) / 1152921504606846976, (186188827297 : ℚ) / 288230376151711744⟩, ⟨(-101323692533 : ℚ) / 576460752303423488, (50661846265 : ℚ) / 288230376151711744⟩], ![⟨(-4681688826923 : ℚ) / 144115188075855872, (4681688827039 : ℚ) / 144115188075855872⟩, ⟨(-4742324700995 : ℚ) / 1152921504606846976, (592790587623 : ℚ) / 144115188075855872⟩, ⟨(-158709296419 : ℚ) / 144115188075855872, (634837185675 : ℚ) / 576460752303423488⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state128, box128⟩

end ABCFlow.N0ReturnTangent.Q2
