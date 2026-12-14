/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State186
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box186 : Fin 2 → JetChecker.Box := ![![⟨(-17577260932181 : ℚ) / 1152921504606846976, (4394315234421 : ℚ) / 288230376151711744⟩, ⟨(-2728491664531 : ℚ) / 1152921504606846976, (1364245832309 : ℚ) / 576460752303423488⟩, ⟨(-897928534787 : ℚ) / 576460752303423488, (448964267383 : ℚ) / 288230376151711744⟩], ![⟨(-96149629386951 : ℚ) / 1152921504606846976, (6009351836885 : ℚ) / 72057594037927936⟩, ⟨(-13611536447567 : ℚ) / 1152921504606846976, (13611536447599 : ℚ) / 1152921504606846976⟩, ⟨(-8818378062863 : ℚ) / 1152921504606846976, (4409189031427 : ℚ) / 576460752303423488⟩]]

def state186 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state186, box186⟩

end ABCFlow.Leg6Tangent.Q2
