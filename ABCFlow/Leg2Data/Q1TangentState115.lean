/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-322150511657 : ℚ) / 576460752303423488, (161075255701 : ℚ) / 288230376151711744⟩, ⟨(-18965799225 : ℚ) / 36028797018963968, (606905575207 : ℚ) / 1152921504606846976⟩, ⟨(-339086460625 : ℚ) / 1152921504606846976, (339086460641 : ℚ) / 1152921504606846976⟩], ![⟨(-4702051671817 : ℚ) / 1152921504606846976, (4702051671475 : ℚ) / 1152921504606846976⟩, ⟨(-4210423072295 : ℚ) / 1152921504606846976, (4210423072285 : ℚ) / 1152921504606846976⟩, ⟨(-576283641095 : ℚ) / 288230376151711744, (2305134564383 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state115, box115⟩

end ABCFlow.Leg2Tangent.Q1
