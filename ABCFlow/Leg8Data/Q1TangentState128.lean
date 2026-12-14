/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-6662390274607 : ℚ) / 1152921504606846976, (6662390274749 : ℚ) / 1152921504606846976⟩, ⟨(-859547361939 : ℚ) / 1152921504606846976, (429773680973 : ℚ) / 576460752303423488⟩, ⟨(-236470234829 : ℚ) / 1152921504606846976, (14779389677 : ℚ) / 72057594037927936⟩], ![⟨(-40293210623087 : ℚ) / 1152921504606846976, (10073302656081 : ℚ) / 288230376151711744⟩, ⟨(-2548841557673 : ℚ) / 576460752303423488, (159302597355 : ℚ) / 36028797018963968⟩, ⟨(-345021077535 : ℚ) / 288230376151711744, (1380084310149 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state128, box128⟩

end ABCFlow.Leg8Tangent.Q1
