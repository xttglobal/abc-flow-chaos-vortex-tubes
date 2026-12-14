/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-1839419 : ℚ) / 288230376151711744, (1839419 : ℚ) / 288230376151711744⟩, ⟨(-271239 : ℚ) / 72057594037927936, (2169923 : ℚ) / 576460752303423488⟩, ⟨(-622287 : ℚ) / 576460752303423488, (38893 : ℚ) / 36028797018963968⟩], ![⟨(-1384702901 : ℚ) / 1152921504606846976, (346175719 : ℚ) / 288230376151711744⟩, ⟨(-745033957 : ℚ) / 1152921504606846976, (745033941 : ℚ) / 1152921504606846976⟩, ⟨(-151165485 : ℚ) / 1152921504606846976, (151165483 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state32, box32⟩

end ABCFlow.N0ReturnTangent.Q3
