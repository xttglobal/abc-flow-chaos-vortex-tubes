/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-472742021 : ℚ) / 1152921504606846976, (472741845 : ℚ) / 1152921504606846976⟩, ⟨(-56645613 : ℚ) / 576460752303423488, (113291219 : ℚ) / 1152921504606846976⟩, ⟨(-49488315 : ℚ) / 576460752303423488, (12372079 : ℚ) / 144115188075855872⟩], ![⟨(-42127342149 : ℚ) / 1152921504606846976, (42127342755 : ℚ) / 1152921504606846976⟩, ⟨(-2431833247 : ℚ) / 1152921504606846976, (607958315 : ℚ) / 288230376151711744⟩, ⟨(-200377967 : ℚ) / 144115188075855872, (801511869 : ℚ) / 576460752303423488⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state51, box51⟩

end ABCFlow.Leg3Tangent.Q0
