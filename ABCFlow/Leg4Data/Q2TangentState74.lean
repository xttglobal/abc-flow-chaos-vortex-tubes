/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-24314028877 : ℚ) / 1152921504606846976, (189953351 : ℚ) / 9007199254740992⟩, ⟨(-34592454985 : ℚ) / 1152921504606846976, (4324056873 : ℚ) / 144115188075855872⟩, ⟨(-6737117781 : ℚ) / 288230376151711744, (13474235563 : ℚ) / 576460752303423488⟩], ![⟨(-256352128641 : ℚ) / 1152921504606846976, (64088032193 : ℚ) / 288230376151711744⟩, ⟨(-285024955815 : ℚ) / 1152921504606846976, (142512477911 : ℚ) / 576460752303423488⟩, ⟨(-110309820313 : ℚ) / 576460752303423488, (220619640621 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state74, box74⟩

end ABCFlow.Leg4Tangent.Q2
