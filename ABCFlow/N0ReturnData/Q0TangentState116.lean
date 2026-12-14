/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-962528398913 : ℚ) / 1152921504606846976, (962528398879 : ℚ) / 1152921504606846976⟩, ⟨(-361544436759 : ℚ) / 576460752303423488, (723088873501 : ℚ) / 1152921504606846976⟩, ⟨(-173156567195 : ℚ) / 576460752303423488, (173156567187 : ℚ) / 576460752303423488⟩], ![⟨(-6385334964959 : ℚ) / 1152921504606846976, (199541717661 : ℚ) / 36028797018963968⟩, ⟨(-2307342772277 : ℚ) / 576460752303423488, (2307342772287 : ℚ) / 576460752303423488⟩, ⟨(-271163895163 : ℚ) / 144115188075855872, (1084655580659 : ℚ) / 576460752303423488⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state116, box116⟩

end ABCFlow.N0ReturnTangent.Q0
