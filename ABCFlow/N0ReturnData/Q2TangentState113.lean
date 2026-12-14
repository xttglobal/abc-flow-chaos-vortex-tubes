/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-459103665525 : ℚ) / 1152921504606846976, (459103664513 : ℚ) / 1152921504606846976⟩, ⟨(-576179135841 : ℚ) / 1152921504606846976, (576179135847 : ℚ) / 1152921504606846976⟩, ⟨(-208980011659 : ℚ) / 576460752303423488, (208980011657 : ℚ) / 576460752303423488⟩], ![⟨(-3213289879197 : ℚ) / 1152921504606846976, (1606644939789 : ℚ) / 576460752303423488⟩, ⟨(-3720645336503 : ℚ) / 1152921504606846976, (1860322668249 : ℚ) / 576460752303423488⟩, ⟨(-657239102249 : ℚ) / 288230376151711744, (1314478204495 : ℚ) / 576460752303423488⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state113, box113⟩

end ABCFlow.N0ReturnTangent.Q2
