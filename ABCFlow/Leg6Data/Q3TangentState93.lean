/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-8739262945 : ℚ) / 1152921504606846976, (4369631405 : ℚ) / 576460752303423488⟩, ⟨(-11045224927 : ℚ) / 1152921504606846976, (11045224921 : ℚ) / 1152921504606846976⟩, ⟨(-99507869 : ℚ) / 288230376151711744, (398031477 : ℚ) / 1152921504606846976⟩], ![⟨(-9901896473 : ℚ) / 72057594037927936, (39607585899 : ℚ) / 288230376151711744⟩, ⟨(-88308791595 : ℚ) / 576460752303423488, (176617583175 : ℚ) / 1152921504606846976⟩, ⟨(-3196709835 : ℚ) / 576460752303423488, (799177459 : ℚ) / 144115188075855872⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state93, box93⟩

end ABCFlow.Leg6Tangent.Q3
