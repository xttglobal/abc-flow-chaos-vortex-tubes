/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-1140153947 : ℚ) / 72057594037927936, (18242462079 : ℚ) / 1152921504606846976⟩, ⟨(-903138331 : ℚ) / 36028797018963968, (28900426585 : ℚ) / 1152921504606846976⟩, ⟨(-22731018413 : ℚ) / 1152921504606846976, (22731018415 : ℚ) / 1152921504606846976⟩], ![⟨(-199488976845 : ℚ) / 1152921504606846976, (199488977237 : ℚ) / 1152921504606846976⟩, ⟨(-226350757811 : ℚ) / 1152921504606846976, (113175378907 : ℚ) / 576460752303423488⟩, ⟨(-176871689995 : ℚ) / 1152921504606846976, (88435844999 : ℚ) / 576460752303423488⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state71, box71⟩

end ABCFlow.N0ReturnTangent.Q2
