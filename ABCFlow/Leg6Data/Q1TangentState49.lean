/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-12076979 : ℚ) / 36028797018963968, (386463327 : ℚ) / 1152921504606846976⟩, ⟨(-26570031 : ℚ) / 576460752303423488, (6642507 : ℚ) / 144115188075855872⟩, ⟨(-144985009 : ℚ) / 1152921504606846976, (144985003 : ℚ) / 1152921504606846976⟩], ![⟨(-11668120203 : ℚ) / 1152921504606846976, (2917030041 : ℚ) / 288230376151711744⟩, ⟨(-1612251377 : ℚ) / 1152921504606846976, (1612251393 : ℚ) / 1152921504606846976⟩, ⟨(-4499916889 : ℚ) / 1152921504606846976, (140622403 : ℚ) / 36028797018963968⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state49, box49⟩

end ABCFlow.Leg6Tangent.Q1
