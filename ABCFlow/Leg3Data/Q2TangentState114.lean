/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-441526165573 : ℚ) / 1152921504606846976, (441526164633 : ℚ) / 1152921504606846976⟩, ⟨(-128060788413 : ℚ) / 288230376151711744, (256121576823 : ℚ) / 576460752303423488⟩, ⟨(-330926764659 : ℚ) / 1152921504606846976, (330926764665 : ℚ) / 1152921504606846976⟩], ![⟨(-3516967519905 : ℚ) / 1152921504606846976, (3516967520011 : ℚ) / 1152921504606846976⟩, ⟨(-1904690379923 : ℚ) / 576460752303423488, (3809380759839 : ℚ) / 1152921504606846976⟩, ⟨(-300540926039 : ℚ) / 144115188075855872, (2404327408311 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state114, box114⟩

end ABCFlow.Leg3Tangent.Q2
