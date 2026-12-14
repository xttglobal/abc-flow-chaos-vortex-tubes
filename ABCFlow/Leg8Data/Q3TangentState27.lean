/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-1352777 : ℚ) / 576460752303423488, (1352775 : ℚ) / 576460752303423488⟩, ⟨(-2048065 : ℚ) / 1152921504606846976, (512019 : ℚ) / 288230376151711744⟩, ⟨(-53359 : ℚ) / 144115188075855872, (426873 : ℚ) / 1152921504606846976⟩], ![⟨(-273768653 : ℚ) / 576460752303423488, (547537307 : ℚ) / 1152921504606846976⟩, ⟨(-408239125 : ℚ) / 1152921504606846976, (204119567 : ℚ) / 576460752303423488⟩, ⟨(-71507883 : ℚ) / 1152921504606846976, (71507883 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state27, box27⟩

end ABCFlow.Leg8Tangent.Q3
