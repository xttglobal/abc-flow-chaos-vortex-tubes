/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-456055 : ℚ) / 1152921504606846976, (57007 : ℚ) / 144115188075855872⟩, ⟨(-344575 : ℚ) / 1152921504606846976, (172289 : ℚ) / 576460752303423488⟩, ⟨(-105789 : ℚ) / 1152921504606846976, (105791 : ℚ) / 1152921504606846976⟩], ![⟨(-106730843 : ℚ) / 1152921504606846976, (106730845 : ℚ) / 1152921504606846976⟩, ⟨(-40353573 : ℚ) / 576460752303423488, (20176787 : ℚ) / 288230376151711744⟩, ⟨(-12274491 : ℚ) / 576460752303423488, (12274491 : ℚ) / 576460752303423488⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state17, box17⟩

end ABCFlow.N0ReturnTangent.Q1
