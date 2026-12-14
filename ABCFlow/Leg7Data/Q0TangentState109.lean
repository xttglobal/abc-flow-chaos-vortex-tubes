/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-251422229029 : ℚ) / 576460752303423488, (502844455887 : ℚ) / 1152921504606846976⟩, ⟨(-406631541197 : ℚ) / 1152921504606846976, (406631541199 : ℚ) / 1152921504606846976⟩, ⟨(-304553676563 : ℚ) / 1152921504606846976, (152276838275 : ℚ) / 576460752303423488⟩], ![⟨(-3751331076873 : ℚ) / 1152921504606846976, (234458192313 : ℚ) / 72057594037927936⟩, ⟨(-2659114059557 : ℚ) / 1152921504606846976, (664778514883 : ℚ) / 288230376151711744⟩, ⟨(-941787446275 : ℚ) / 576460752303423488, (470893723143 : ℚ) / 288230376151711744⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state109, box109⟩

end ABCFlow.Leg7Tangent.Q0
