/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-6466557367 : ℚ) / 576460752303423488, (6466557375 : ℚ) / 576460752303423488⟩, ⟨(-15363527223 : ℚ) / 1152921504606846976, (1920440927 : ℚ) / 144115188075855872⟩, ⟨(-152511195 : ℚ) / 576460752303423488, (152511193 : ℚ) / 576460752303423488⟩], ![⟨(-227073887245 : ℚ) / 1152921504606846976, (56768471821 : ℚ) / 288230376151711744⟩, ⟨(-30700922655 : ℚ) / 144115188075855872, (245607381345 : ℚ) / 1152921504606846976⟩, ⟨(-2427940021 : ℚ) / 576460752303423488, (4855880041 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state96, box96⟩

end ABCFlow.Leg6Tangent.Q2
