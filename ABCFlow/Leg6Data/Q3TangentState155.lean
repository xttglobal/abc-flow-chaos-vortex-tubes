/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State155
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box155 : Fin 2 → JetChecker.Box := ![![⟨(-1948930672939 : ℚ) / 576460752303423488, (974465335517 : ℚ) / 288230376151711744⟩, ⟨(-311568187051 : ℚ) / 1152921504606846976, (311568187057 : ℚ) / 1152921504606846976⟩, ⟨(-189608199321 : ℚ) / 1152921504606846976, (5925256229 : ℚ) / 36028797018963968⟩], ![⟨(-5009054261221 : ℚ) / 144115188075855872, (40072434088917 : ℚ) / 1152921504606846976⟩, ⟨(-1936488330989 : ℚ) / 1152921504606846976, (1936488330975 : ℚ) / 1152921504606846976⟩, ⟨(-554695131653 : ℚ) / 576460752303423488, (554695131651 : ℚ) / 576460752303423488⟩]]

def state155 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state155, box155⟩

end ABCFlow.Leg6Tangent.Q3
