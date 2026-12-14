/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State163
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box163 : Fin 2 → JetChecker.Box := ![![⟨(-1646093005951 : ℚ) / 576460752303423488, (3292186021647 : ℚ) / 1152921504606846976⟩, ⟨(-357225164941 : ℚ) / 576460752303423488, (714450329951 : ℚ) / 1152921504606846976⟩, ⟨(-79099439671 : ℚ) / 288230376151711744, (316397758677 : ℚ) / 1152921504606846976⟩], ![⟨(-8210564352545 : ℚ) / 288230376151711744, (8210564354019 : ℚ) / 288230376151711744⟩, ⟨(-984309673161 : ℚ) / 288230376151711744, (246077418293 : ℚ) / 72057594037927936⟩, ⟨(-399121033781 : ℚ) / 288230376151711744, (1596484135123 : ℚ) / 1152921504606846976⟩]]

def state163 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state163, box163⟩

end ABCFlow.Leg6Tangent.Q2
