/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-2113191 : ℚ) / 576460752303423488, (2113195 : ℚ) / 576460752303423488⟩, ⟨(-3579207 : ℚ) / 1152921504606846976, (3579221 : ℚ) / 1152921504606846976⟩, ⟨(-1335001 : ℚ) / 1152921504606846976, (166875 : ℚ) / 144115188075855872⟩], ![⟨(-27185367 : ℚ) / 576460752303423488, (54370739 : ℚ) / 1152921504606846976⟩, ⟨(-1434401 : ℚ) / 36028797018963968, (45900835 : ℚ) / 1152921504606846976⟩, ⟨(-9822783 : ℚ) / 576460752303423488, (19645567 : ℚ) / 1152921504606846976⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state22, box22⟩

end ABCFlow.Leg6Tangent.Q3
