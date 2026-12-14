/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-17634087983 : ℚ) / 36028797018963968, (564290813001 : ℚ) / 1152921504606846976⟩, ⟨(-222566203835 : ℚ) / 1152921504606846976, (222566203819 : ℚ) / 1152921504606846976⟩, ⟨(-47984155267 : ℚ) / 576460752303423488, (47984155271 : ℚ) / 576460752303423488⟩], ![⟨(-584416219359 : ℚ) / 144115188075855872, (2337664876807 : ℚ) / 576460752303423488⟩, ⟨(-394105220129 : ℚ) / 288230376151711744, (1576420880561 : ℚ) / 1152921504606846976⟩, ⟨(-320156036219 : ℚ) / 576460752303423488, (320156036211 : ℚ) / 576460752303423488⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state105, box105⟩

end ABCFlow.Leg4Tangent.Q0
