/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-246676942323 : ℚ) / 1152921504606846976, (3854327235 : ℚ) / 18014398509481984⟩, ⟨(-37957245165 : ℚ) / 576460752303423488, (37957245175 : ℚ) / 576460752303423488⟩, ⟨(-27595383217 : ℚ) / 576460752303423488, (55190766421 : ℚ) / 1152921504606846976⟩], ![⟨(-499826299451 : ℚ) / 288230376151711744, (124956574923 : ℚ) / 72057594037927936⟩, ⟨(-146886595371 : ℚ) / 288230376151711744, (293773190735 : ℚ) / 576460752303423488⟩, ⟨(-213363304789 : ℚ) / 576460752303423488, (426726609591 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state86, box86⟩

end ABCFlow.N0ReturnTangent.Q1
