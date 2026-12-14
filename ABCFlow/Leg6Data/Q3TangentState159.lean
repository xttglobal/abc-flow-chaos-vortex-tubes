/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State159
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box159 : Fin 2 → JetChecker.Box := ![![⟨(-4301884941297 : ℚ) / 1152921504606846976, (4301884937187 : ℚ) / 1152921504606846976⟩, ⟨(-101381322171 : ℚ) / 288230376151711744, (25345330543 : ℚ) / 72057594037927936⟩, ⟨(-65577943013 : ℚ) / 288230376151711744, (131155886029 : ℚ) / 576460752303423488⟩], ![⟨(-43695338314677 : ℚ) / 1152921504606846976, (10923834578439 : ℚ) / 288230376151711744⟩, ⟨(-1184383271229 : ℚ) / 576460752303423488, (2368766542445 : ℚ) / 1152921504606846976⟩, ⟨(-1422072437721 : ℚ) / 1152921504606846976, (1422072437719 : ℚ) / 1152921504606846976⟩]]

def state159 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state159, box159⟩

end ABCFlow.Leg6Tangent.Q3
