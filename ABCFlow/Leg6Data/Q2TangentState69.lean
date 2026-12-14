/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-1428780565 : ℚ) / 576460752303423488, (2857561029 : ℚ) / 1152921504606846976⟩, ⟨(-433099211 : ℚ) / 1152921504606846976, (433099209 : ℚ) / 1152921504606846976⟩, ⟨(-16084717 : ℚ) / 36028797018963968, (514710931 : ℚ) / 1152921504606846976⟩], ![⟨(-20047831933 : ℚ) / 288230376151711744, (80191327715 : ℚ) / 1152921504606846976⟩, ⟨(-3600103765 : ℚ) / 576460752303423488, (900025941 : ℚ) / 144115188075855872⟩, ⟨(-8573751799 : ℚ) / 1152921504606846976, (4286875897 : ℚ) / 576460752303423488⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state69, box69⟩

end ABCFlow.Leg6Tangent.Q2
