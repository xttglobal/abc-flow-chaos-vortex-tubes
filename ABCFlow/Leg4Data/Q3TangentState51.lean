/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-437904745 : ℚ) / 1152921504606846976, (855281 : ℚ) / 2251799813685248⟩, ⟨(-49665711 : ℚ) / 576460752303423488, (49665701 : ℚ) / 576460752303423488⟩, ⟨(-22191477 : ℚ) / 288230376151711744, (88765909 : ℚ) / 1152921504606846976⟩], ![⟨(-10504293115 : ℚ) / 288230376151711744, (5252146629 : ℚ) / 144115188075855872⟩, ⟨(-35101593 : ℚ) / 18014398509481984, (2246501955 : ℚ) / 1152921504606846976⟩, ⟨(-1479491883 : ℚ) / 1152921504606846976, (369872971 : ℚ) / 288230376151711744⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state51, box51⟩

end ABCFlow.Leg4Tangent.Q3
