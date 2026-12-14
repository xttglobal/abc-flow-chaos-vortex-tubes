/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-184692194129 : ℚ) / 576460752303423488, (369384386095 : ℚ) / 1152921504606846976⟩, ⟨(-332653741975 : ℚ) / 1152921504606846976, (332653741983 : ℚ) / 1152921504606846976⟩, ⟨(-72526435685 : ℚ) / 288230376151711744, (290105742739 : ℚ) / 1152921504606846976⟩], ![⟨(-2937465531889 : ℚ) / 1152921504606846976, (734366383319 : ℚ) / 288230376151711744⟩, ⟨(-2308352559007 : ℚ) / 1152921504606846976, (2308352559017 : ℚ) / 1152921504606846976⟩, ⟨(-239319699553 : ℚ) / 144115188075855872, (1914557596419 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state111, box111⟩

end ABCFlow.Leg4Tangent.Q3
