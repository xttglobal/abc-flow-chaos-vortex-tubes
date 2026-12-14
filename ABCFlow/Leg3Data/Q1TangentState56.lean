/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-413240899 : ℚ) / 288230376151711744, (413241143 : ℚ) / 288230376151711744⟩, ⟨(-315070291 : ℚ) / 576460752303423488, (157535145 : ℚ) / 288230376151711744⟩, ⟨(-511310923 : ℚ) / 1152921504606846976, (127827731 : ℚ) / 288230376151711744⟩], ![⟨(-47960280859 : ℚ) / 576460752303423488, (2997517585 : ℚ) / 36028797018963968⟩, ⟨(-1005379833 : ℚ) / 144115188075855872, (8043038667 : ℚ) / 1152921504606846976⟩, ⟨(-759572003 : ℚ) / 144115188075855872, (3038288011 : ℚ) / 576460752303423488⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state56, box56⟩

end ABCFlow.Leg3Tangent.Q1
