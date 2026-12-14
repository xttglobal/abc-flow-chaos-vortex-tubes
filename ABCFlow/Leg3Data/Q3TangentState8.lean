/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-30619 : ℚ) / 576460752303423488, (61239 : ℚ) / 1152921504606846976⟩, ⟨(-30535 : ℚ) / 576460752303423488, (30537 : ℚ) / 576460752303423488⟩, ⟨(-21989 : ℚ) / 576460752303423488, (21989 : ℚ) / 576460752303423488⟩], ![⟨(-16380467 : ℚ) / 1152921504606846976, (16380467 : ℚ) / 1152921504606846976⟩, ⟨(-4106047 : ℚ) / 288230376151711744, (2053023 : ℚ) / 144115188075855872⟩, ⟨(-2962659 : ℚ) / 288230376151711744, (2962659 : ℚ) / 288230376151711744⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state8, box8⟩

end ABCFlow.Leg3Tangent.Q3
