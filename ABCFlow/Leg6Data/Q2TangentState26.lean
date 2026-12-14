/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-15140059 : ℚ) / 1152921504606846976, (3785013 : ℚ) / 288230376151711744⟩, ⟨(-8986377 : ℚ) / 1152921504606846976, (35103 : ℚ) / 4503599627370496⟩, ⟨(-1374401 : ℚ) / 288230376151711744, (5497603 : ℚ) / 1152921504606846976⟩], ![⟨(-120828801 : ℚ) / 576460752303423488, (241657605 : ℚ) / 1152921504606846976⟩, ⟨(-151685933 : ℚ) / 1152921504606846976, (18960741 : ℚ) / 144115188075855872⟩, ⟨(-53528383 : ℚ) / 576460752303423488, (53528383 : ℚ) / 576460752303423488⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state26, box26⟩

end ABCFlow.Leg6Tangent.Q2
