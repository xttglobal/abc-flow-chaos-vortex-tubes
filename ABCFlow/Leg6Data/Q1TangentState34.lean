/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-51076013 : ℚ) / 1152921504606846976, (25537997 : ℚ) / 576460752303423488⟩, ⟨(-42458641 : ℚ) / 1152921504606846976, (10614657 : ℚ) / 288230376151711744⟩, ⟨(-14836001 : ℚ) / 576460752303423488, (29672003 : ℚ) / 1152921504606846976⟩], ![⟨(-1307390779 : ℚ) / 1152921504606846976, (163423851 : ℚ) / 144115188075855872⟩, ⟨(-296567305 : ℚ) / 288230376151711744, (593134631 : ℚ) / 576460752303423488⟩, ⟨(-880589719 : ℚ) / 1152921504606846976, (110073715 : ℚ) / 144115188075855872⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state34, box34⟩

end ABCFlow.Leg6Tangent.Q1
