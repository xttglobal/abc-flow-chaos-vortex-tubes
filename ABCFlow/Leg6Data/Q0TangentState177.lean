/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State177
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box177 : Fin 2 → JetChecker.Box := ![![⟨(-1722572103741 : ℚ) / 576460752303423488, (3445144209573 : ℚ) / 1152921504606846976⟩, ⟨(-324390791423 : ℚ) / 144115188075855872, (1297563165719 : ℚ) / 576460752303423488⟩, ⟨(-2637819447273 : ℚ) / 1152921504606846976, (2637819447311 : ℚ) / 1152921504606846976⟩], ![⟨(-21571970231693 : ℚ) / 1152921504606846976, (21571970231331 : ℚ) / 1152921504606846976⟩, ⟨(-13084913664139 : ℚ) / 1152921504606846976, (6542456832067 : ℚ) / 576460752303423488⟩, ⟨(-12944139265929 : ℚ) / 1152921504606846976, (12944139265925 : ℚ) / 1152921504606846976⟩]]

def state177 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state177, box177⟩

end ABCFlow.Leg6Tangent.Q0
