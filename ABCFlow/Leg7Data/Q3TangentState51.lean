/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-591350689 : ℚ) / 1152921504606846976, (73918815 : ℚ) / 144115188075855872⟩, ⟨(-69321075 : ℚ) / 576460752303423488, (4332567 : ℚ) / 36028797018963968⟩, ⟨(-120947597 : ℚ) / 1152921504606846976, (7559225 : ℚ) / 72057594037927936⟩], ![⟨(-45137042103 : ℚ) / 1152921504606846976, (11284260675 : ℚ) / 288230376151711744⟩, ⟨(-1453854851 : ℚ) / 576460752303423488, (1453854855 : ℚ) / 576460752303423488⟩, ⟨(-1865600619 : ℚ) / 1152921504606846976, (233200077 : ℚ) / 144115188075855872⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state51, box51⟩

end ABCFlow.Leg7Tangent.Q3
