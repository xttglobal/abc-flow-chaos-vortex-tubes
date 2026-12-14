/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-346626764503 : ℚ) / 576460752303423488, (693253534335 : ℚ) / 1152921504606846976⟩, ⟨(-13625554277 : ℚ) / 576460752303423488, (1703194295 : ℚ) / 72057594037927936⟩, ⟨(-10535412141 : ℚ) / 1152921504606846976, (10535412141 : ℚ) / 1152921504606846976⟩], ![⟨(-11123855012999 : ℚ) / 1152921504606846976, (11123855012185 : ℚ) / 1152921504606846976⟩, ⟨(-331203557147 : ℚ) / 1152921504606846976, (165601778573 : ℚ) / 576460752303423488⟩, ⟨(-70346246715 : ℚ) / 1152921504606846976, (70346246717 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state120, box120⟩

end ABCFlow.Leg6Tangent.Q0
