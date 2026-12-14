/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-973983 : ℚ) / 1152921504606846976, (486993 : ℚ) / 576460752303423488⟩, ⟨(-394725 : ℚ) / 576460752303423488, (49341 : ℚ) / 72057594037927936⟩, ⟨(-38847 : ℚ) / 288230376151711744, (38847 : ℚ) / 288230376151711744⟩], ![⟨(-222180483 : ℚ) / 1152921504606846976, (55545121 : ℚ) / 288230376151711744⟩, ⟨(-45068981 : ℚ) / 288230376151711744, (180275929 : ℚ) / 1152921504606846976⟩, ⟨(-8283739 : ℚ) / 288230376151711744, (33134957 : ℚ) / 1152921504606846976⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state22, box22⟩

end ABCFlow.N0ReturnTangent.Q1
