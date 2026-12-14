/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-10688494213 : ℚ) / 576460752303423488, (21376987471 : ℚ) / 1152921504606846976⟩, ⟨(-2007828907 : ℚ) / 72057594037927936, (4015657813 : ℚ) / 144115188075855872⟩, ⟨(-24732545893 : ℚ) / 1152921504606846976, (12366272947 : ℚ) / 576460752303423488⟩], ![⟨(-217513659231 : ℚ) / 1152921504606846976, (54378414895 : ℚ) / 288230376151711744⟩, ⟨(-125655154689 : ℚ) / 576460752303423488, (251310309381 : ℚ) / 1152921504606846976⟩, ⟨(-192235725121 : ℚ) / 1152921504606846976, (48058931281 : ℚ) / 288230376151711744⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state72, box72⟩

end ABCFlow.N0ReturnTangent.Q2
