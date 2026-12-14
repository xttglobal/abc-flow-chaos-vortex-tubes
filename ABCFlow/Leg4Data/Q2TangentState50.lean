/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-346524187 : ℚ) / 1152921504606846976, (173262109 : ℚ) / 576460752303423488⟩, ⟨(-37131165 : ℚ) / 576460752303423488, (74262327 : ℚ) / 1152921504606846976⟩, ⟨(-32801361 : ℚ) / 576460752303423488, (65602721 : ℚ) / 1152921504606846976⟩], ![⟨(-4430723049 : ℚ) / 144115188075855872, (35445784469 : ℚ) / 1152921504606846976⟩, ⟨(-1958471397 : ℚ) / 1152921504606846976, (1958471395 : ℚ) / 1152921504606846976⟩, ⟨(-302443473 : ℚ) / 288230376151711744, (1209773891 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state50, box50⟩

end ABCFlow.Leg4Tangent.Q2
