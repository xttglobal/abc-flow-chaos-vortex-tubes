/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-46716041 : ℚ) / 144115188075855872, (186864363 : ℚ) / 576460752303423488⟩, ⟨(-84064701 : ℚ) / 1152921504606846976, (21016175 : ℚ) / 288230376151711744⟩, ⟨(-36471549 : ℚ) / 576460752303423488, (18235775 : ℚ) / 288230376151711744⟩], ![⟨(-4449242601 : ℚ) / 144115188075855872, (1112310663 : ℚ) / 36028797018963968⟩, ⟨(-524049285 : ℚ) / 288230376151711744, (2096197145 : ℚ) / 1152921504606846976⟩, ⟨(-650557977 : ℚ) / 576460752303423488, (1301115953 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state50, box50⟩

end ABCFlow.Leg3Tangent.Q1
