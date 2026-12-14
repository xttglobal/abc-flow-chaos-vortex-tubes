/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-152718459 : ℚ) / 1152921504606846976, (152717939 : ℚ) / 1152921504606846976⟩, ⟨(-8428337 : ℚ) / 288230376151711744, (33713319 : ℚ) / 1152921504606846976⟩, ⟨(-24333799 : ℚ) / 1152921504606846976, (12166899 : ℚ) / 576460752303423488⟩], ![⟨(-8114258837 : ℚ) / 576460752303423488, (507141179 : ℚ) / 36028797018963968⟩, ⟨(-108154201 : ℚ) / 72057594037927936, (1730467217 : ℚ) / 1152921504606846976⟩, ⟨(-379885947 : ℚ) / 576460752303423488, (759771895 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state45, box45⟩

end ABCFlow.Leg7Tangent.Q1
