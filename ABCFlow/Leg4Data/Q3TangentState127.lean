/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-5121112588527 : ℚ) / 1152921504606846976, (5121112585367 : ℚ) / 1152921504606846976⟩, ⟨(-25855668761 : ℚ) / 36028797018963968, (827381400353 : ℚ) / 1152921504606846976⟩, ⟨(-249489515739 : ℚ) / 1152921504606846976, (249489515737 : ℚ) / 1152921504606846976⟩], ![⟨(-8737726923655 : ℚ) / 288230376151711744, (17475453848315 : ℚ) / 576460752303423488⟩, ⟨(-5523968215125 : ℚ) / 1152921504606846976, (5523968215123 : ℚ) / 1152921504606846976⟩, ⟨(-1637432095999 : ℚ) / 1152921504606846976, (409358023999 : ℚ) / 288230376151711744⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state127, box127⟩

end ABCFlow.Leg4Tangent.Q3
