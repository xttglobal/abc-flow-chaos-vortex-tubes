/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-296708634259 : ℚ) / 1152921504606846976, (148354317563 : ℚ) / 576460752303423488⟩, ⟨(-7900270893 : ℚ) / 144115188075855872, (15800541789 : ℚ) / 288230376151711744⟩, ⟨(-19185204111 : ℚ) / 576460752303423488, (38370408211 : ℚ) / 1152921504606846976⟩], ![⟨(-87018401111 : ℚ) / 36028797018963968, (174036802083 : ℚ) / 72057594037927936⟩, ⟨(-565532854531 : ℚ) / 1152921504606846976, (141383213637 : ℚ) / 288230376151711744⟩, ⟨(-85662929227 : ℚ) / 288230376151711744, (42831464611 : ℚ) / 144115188075855872⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state89, box89⟩

end ABCFlow.Leg3Tangent.Q3
