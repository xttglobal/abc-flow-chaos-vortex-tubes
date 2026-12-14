/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-2854563876573 : ℚ) / 576460752303423488, (5709127754269 : ℚ) / 1152921504606846976⟩, ⟨(-742209665197 : ℚ) / 1152921504606846976, (742209665183 : ℚ) / 1152921504606846976⟩, ⟨(-202233541165 : ℚ) / 1152921504606846976, (101116770577 : ℚ) / 576460752303423488⟩], ![⟨(-37020408596097 : ℚ) / 1152921504606846976, (9255102149335 : ℚ) / 288230376151711744⟩, ⟨(-2359130468885 : ℚ) / 576460752303423488, (1179565234449 : ℚ) / 288230376151711744⟩, ⟨(-1264913754763 : ℚ) / 1152921504606846976, (1264913754777 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state127, box127⟩

end ABCFlow.N0ReturnTangent.Q1
