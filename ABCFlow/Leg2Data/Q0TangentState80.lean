/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-40764019293 : ℚ) / 576460752303423488, (10191004795 : ℚ) / 144115188075855872⟩, ⟨(-18180649617 : ℚ) / 576460752303423488, (36361299227 : ℚ) / 1152921504606846976⟩, ⟨(-56124804313 : ℚ) / 1152921504606846976, (56124804321 : ℚ) / 1152921504606846976⟩], ![⟨(-363122438207 : ℚ) / 576460752303423488, (726244876563 : ℚ) / 1152921504606846976⟩, ⟨(-305251481639 : ℚ) / 1152921504606846976, (152625740813 : ℚ) / 576460752303423488⟩, ⟨(-117502392851 : ℚ) / 288230376151711744, (470009571419 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state80, box80⟩

end ABCFlow.Leg2Tangent.Q0
