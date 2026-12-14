/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-7359069 : ℚ) / 1152921504606846976, (1839759 : ℚ) / 288230376151711744⟩, ⟨(-542119 : ℚ) / 144115188075855872, (1084233 : ℚ) / 288230376151711744⟩, ⟨(-1244045 : ℚ) / 1152921504606846976, (311011 : ℚ) / 288230376151711744⟩], ![⟨(-692412125 : ℚ) / 576460752303423488, (1384824263 : ℚ) / 1152921504606846976⟩, ⟨(-372184145 : ℚ) / 576460752303423488, (744368293 : ℚ) / 1152921504606846976⟩, ⟨(-151018203 : ℚ) / 1152921504606846976, (37754551 : ℚ) / 288230376151711744⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state32, box32⟩

end ABCFlow.N0ReturnTangent.Q2
