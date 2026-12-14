/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State172
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box172 : Fin 2 → JetChecker.Box := ![![⟨(-830090703211 : ℚ) / 576460752303423488, (1660181405333 : ℚ) / 1152921504606846976⟩, ⟨(-159196531301 : ℚ) / 144115188075855872, (636786125209 : ℚ) / 576460752303423488⟩, ⟨(-349711959681 : ℚ) / 288230376151711744, (1398847838741 : ℚ) / 1152921504606846976⟩], ![⟨(-14183280331235 : ℚ) / 1152921504606846976, (14183280330989 : ℚ) / 1152921504606846976⟩, ⟨(-6718134935189 : ℚ) / 1152921504606846976, (6718134935173 : ℚ) / 1152921504606846976⟩, ⟨(-3450712181265 : ℚ) / 576460752303423488, (215669511329 : ℚ) / 36028797018963968⟩]]

def state172 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state172, box172⟩

end ABCFlow.Leg6Tangent.Q3
