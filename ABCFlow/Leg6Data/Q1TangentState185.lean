/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State185
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box185 : Fin 2 → JetChecker.Box := ![![⟨(-15372204541783 : ℚ) / 1152921504606846976, (15372204545055 : ℚ) / 1152921504606846976⟩, ⟨(-2775162259579 : ℚ) / 1152921504606846976, (2775162259593 : ℚ) / 1152921504606846976⟩, ⟨(-1882165458533 : ℚ) / 1152921504606846976, (941082729279 : ℚ) / 576460752303423488⟩], ![⟨(-84080878969177 : ℚ) / 1152921504606846976, (84080878965873 : ℚ) / 1152921504606846976⟩, ⟨(-6917000765525 : ℚ) / 576460752303423488, (3458500382763 : ℚ) / 288230376151711744⟩, ⟨(-9233001086981 : ℚ) / 1152921504606846976, (9233001086957 : ℚ) / 1152921504606846976⟩]]

def state185 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state185, box185⟩

end ABCFlow.Leg6Tangent.Q1
