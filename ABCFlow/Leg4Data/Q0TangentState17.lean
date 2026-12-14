/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-92351 : ℚ) / 288230376151711744, (1443 : ℚ) / 4503599627370496⟩, ⟨(-279187 : ℚ) / 1152921504606846976, (279181 : ℚ) / 1152921504606846976⟩, ⟨(-85647 : ℚ) / 1152921504606846976, (21411 : ℚ) / 288230376151711744⟩], ![⟨(-6624769 : ℚ) / 72057594037927936, (105996307 : ℚ) / 1152921504606846976⟩, ⟨(-10020507 : ℚ) / 144115188075855872, (80164053 : ℚ) / 1152921504606846976⟩, ⟨(-24350799 : ℚ) / 1152921504606846976, (24350797 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state17, box17⟩

end ABCFlow.Leg4Tangent.Q0
