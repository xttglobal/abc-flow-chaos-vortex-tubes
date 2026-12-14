/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-513473169 : ℚ) / 1152921504606846976, (513472969 : ℚ) / 1152921504606846976⟩, ⟨(-62451097 : ℚ) / 576460752303423488, (124902185 : ℚ) / 1152921504606846976⟩, ⟨(-109011367 : ℚ) / 1152921504606846976, (13626421 : ℚ) / 144115188075855872⟩], ![⟨(-42280819259 : ℚ) / 1152921504606846976, (42280819405 : ℚ) / 1152921504606846976⟩, ⟨(-2491238867 : ℚ) / 1152921504606846976, (2491238865 : ℚ) / 1152921504606846976⟩, ⟨(-825282533 : ℚ) / 576460752303423488, (1650565065 : ℚ) / 1152921504606846976⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state51, box51⟩

end ABCFlow.Leg2Tangent.Q0
