/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-572991959705 : ℚ) / 1152921504606846976, (286495979975 : ℚ) / 576460752303423488⟩, ⟨(-82026257701 : ℚ) / 144115188075855872, (656210061613 : ℚ) / 1152921504606846976⟩, ⟨(-417403283095 : ℚ) / 1152921504606846976, (26087705193 : ℚ) / 72057594037927936⟩], ![⟨(-1968015360003 : ℚ) / 576460752303423488, (3936030719233 : ℚ) / 1152921504606846976⟩, ⟨(-4227978539279 : ℚ) / 1152921504606846976, (4227978539273 : ℚ) / 1152921504606846976⟩, ⟨(-2629358894227 : ℚ) / 1152921504606846976, (164334930889 : ℚ) / 72057594037927936⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state114, box114⟩

end ABCFlow.N0ReturnTangent.Q3
