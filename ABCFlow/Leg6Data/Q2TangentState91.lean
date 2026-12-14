/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-28344703 : ℚ) / 4503599627370496, (3628121965 : ℚ) / 576460752303423488⟩, ⟨(-2190562671 : ℚ) / 288230376151711744, (2190562699 : ℚ) / 288230376151711744⟩, ⟨(-264541853 : ℚ) / 576460752303423488, (264541849 : ℚ) / 576460752303423488⟩], ![⟨(-66754106183 : ℚ) / 576460752303423488, (16688526547 : ℚ) / 144115188075855872⟩, ⟨(-140095523169 : ℚ) / 1152921504606846976, (140095523229 : ℚ) / 1152921504606846976⟩, ⟨(-8501501049 : ℚ) / 1152921504606846976, (8501501043 : ℚ) / 1152921504606846976⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state91, box91⟩

end ABCFlow.Leg6Tangent.Q2
