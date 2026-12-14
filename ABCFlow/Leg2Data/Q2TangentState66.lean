/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-2793364547 : ℚ) / 288230376151711744, (698341239 : ℚ) / 72057594037927936⟩, ⟨(-11797575525 : ℚ) / 1152921504606846976, (5898787763 : ℚ) / 576460752303423488⟩, ⟨(-1245351793 : ℚ) / 144115188075855872, (9962814347 : ℚ) / 1152921504606846976⟩], ![⟨(-99049152615 : ℚ) / 576460752303423488, (198098305155 : ℚ) / 1152921504606846976⟩, ⟨(-102312969255 : ℚ) / 1152921504606846976, (102312969255 : ℚ) / 1152921504606846976⟩, ⟨(-42969044801 : ℚ) / 576460752303423488, (42969044799 : ℚ) / 576460752303423488⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state66, box66⟩

end ABCFlow.Leg2Tangent.Q2
