/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-353495735 : ℚ) / 576460752303423488, (353495719 : ℚ) / 576460752303423488⟩, ⟨(-33438787 : ℚ) / 576460752303423488, (66877575 : ℚ) / 1152921504606846976⟩, ⟨(-114558385 : ℚ) / 1152921504606846976, (114558377 : ℚ) / 1152921504606846976⟩], ![⟨(-21423383375 : ℚ) / 1152921504606846976, (21423383337 : ℚ) / 1152921504606846976⟩, ⟨(-15830109 : ℚ) / 9007199254740992, (2026253947 : ℚ) / 1152921504606846976⟩, ⟨(-3533167487 : ℚ) / 1152921504606846976, (883291869 : ℚ) / 288230376151711744⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state53, box53⟩

end ABCFlow.Leg6Tangent.Q0
