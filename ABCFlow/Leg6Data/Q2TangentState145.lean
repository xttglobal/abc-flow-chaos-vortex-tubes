/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State145
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box145 : Fin 2 → JetChecker.Box := ![![⟨(-9573696513 : ℚ) / 9007199254740992, (612716578943 : ℚ) / 576460752303423488⟩, ⟨(-135017892735 : ℚ) / 576460752303423488, (33754473197 : ℚ) / 144115188075855872⟩, ⟨(-91465362825 : ℚ) / 576460752303423488, (45732681411 : ℚ) / 288230376151711744⟩], ![⟨(-6567772797965 : ℚ) / 576460752303423488, (13135545598485 : ℚ) / 1152921504606846976⟩, ⟨(-446470381273 : ℚ) / 288230376151711744, (1785881525157 : ℚ) / 1152921504606846976⟩, ⟨(-1149004837535 : ℚ) / 1152921504606846976, (574502418767 : ℚ) / 576460752303423488⟩]]

def state145 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state145, box145⟩

end ABCFlow.Leg6Tangent.Q2
