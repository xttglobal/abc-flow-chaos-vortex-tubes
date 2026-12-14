/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State174
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box174 : Fin 2 → JetChecker.Box := ![![⟨(-59268085531 : ℚ) / 36028797018963968, (29634042751 : ℚ) / 18014398509481984⟩, ⟨(-808858433 : ℚ) / 562949953421312, (1656542070787 : ℚ) / 1152921504606846976⟩, ⟨(-31387910099 : ℚ) / 18014398509481984, (251103280795 : ℚ) / 144115188075855872⟩], ![⟨(-7250152137167 : ℚ) / 576460752303423488, (14500304274123 : ℚ) / 1152921504606846976⟩, ⟨(-4291547375717 : ℚ) / 576460752303423488, (4291547375711 : ℚ) / 576460752303423488⟩, ⟨(-4953582177127 : ℚ) / 576460752303423488, (9907164354249 : ℚ) / 1152921504606846976⟩]]

def state174 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state174, box174⟩

end ABCFlow.Leg6Tangent.Q3
