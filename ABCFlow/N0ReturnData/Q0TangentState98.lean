/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-725463855877 : ℚ) / 1152921504606846976, (725463855639 : ℚ) / 1152921504606846976⟩, ⟨(-47430031023 : ℚ) / 576460752303423488, (94860062051 : ℚ) / 1152921504606846976⟩, ⟨(-33113890791 : ℚ) / 576460752303423488, (33113890787 : ℚ) / 576460752303423488⟩], ![⟨(-2894084232295 : ℚ) / 576460752303423488, (5788168465567 : ℚ) / 1152921504606846976⟩, ⟨(-683992490325 : ℚ) / 1152921504606846976, (683992490327 : ℚ) / 1152921504606846976⟩, ⟨(-461774468105 : ℚ) / 1152921504606846976, (115443617027 : ℚ) / 288230376151711744⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state98, box98⟩

end ABCFlow.N0ReturnTangent.Q0
