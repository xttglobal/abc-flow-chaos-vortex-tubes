/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-98017915381 : ℚ) / 288230376151711744, (392071661791 : ℚ) / 1152921504606846976⟩, ⟨(-198970063493 : ℚ) / 576460752303423488, (49742515875 : ℚ) / 144115188075855872⟩, ⟨(-360171477053 : ℚ) / 1152921504606846976, (360171477027 : ℚ) / 1152921504606846976⟩], ![⟨(-340006057205 : ℚ) / 144115188075855872, (2720048458079 : ℚ) / 1152921504606846976⟩, ⟨(-1224967094481 : ℚ) / 576460752303423488, (2449934188957 : ℚ) / 1152921504606846976⟩, ⟨(-2119501959249 : ℚ) / 1152921504606846976, (2119501959265 : ℚ) / 1152921504606846976⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state110, box110⟩

end ABCFlow.Leg8Tangent.Q3
