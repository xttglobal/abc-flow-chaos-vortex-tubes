/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-25111954619 : ℚ) / 72057594037927936, (100447818505 : ℚ) / 288230376151711744⟩, ⟨(-287472352915 : ℚ) / 1152921504606846976, (287472352907 : ℚ) / 1152921504606846976⟩, ⟨(-99021146651 : ℚ) / 576460752303423488, (198042293305 : ℚ) / 1152921504606846976⟩], ![⟨(-3260061727285 : ℚ) / 1152921504606846976, (3260061727553 : ℚ) / 1152921504606846976⟩, ⟨(-2008921115249 : ℚ) / 1152921504606846976, (2008921115271 : ℚ) / 1152921504606846976⟩, ⟨(-653378595855 : ℚ) / 576460752303423488, (1306757191699 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state109, box109⟩

end ABCFlow.Leg4Tangent.Q2
