/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-2963077919 : ℚ) / 1152921504606846976, (185192367 : ℚ) / 72057594037927936⟩, ⟨(-1367447275 : ℚ) / 1152921504606846976, (683723641 : ℚ) / 576460752303423488⟩, ⟨(-1159450621 : ℚ) / 1152921504606846976, (579725301 : ℚ) / 576460752303423488⟩], ![⟨(-63641394403 : ℚ) / 1152921504606846976, (31820697201 : ℚ) / 576460752303423488⟩, ⟨(-10898282093 : ℚ) / 576460752303423488, (21796564185 : ℚ) / 1152921504606846976⟩, ⟨(-18500654967 : ℚ) / 1152921504606846976, (4625163739 : ℚ) / 288230376151711744⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state78, box78⟩

end ABCFlow.Leg6Tangent.Q2
