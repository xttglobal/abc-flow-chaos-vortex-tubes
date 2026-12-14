/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State156
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box156 : Fin 2 → JetChecker.Box := ![![⟨(-4116492800985 : ℚ) / 1152921504606846976, (64320200161 : ℚ) / 18014398509481984⟩, ⟨(-159156075149 : ℚ) / 576460752303423488, (318312150355 : ℚ) / 1152921504606846976⟩, ⟨(-105569355949 : ℚ) / 576460752303423488, (211138711907 : ℚ) / 1152921504606846976⟩], ![⟨(-42170859738535 : ℚ) / 1152921504606846976, (2635678733055 : ℚ) / 72057594037927936⟩, ⟨(-974641429255 : ℚ) / 576460752303423488, (487320714619 : ℚ) / 288230376151711744⟩, ⟨(-1213189439881 : ℚ) / 1152921504606846976, (606594719939 : ℚ) / 576460752303423488⟩]]

def state156 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state156, box156⟩

end ABCFlow.Leg6Tangent.Q1
