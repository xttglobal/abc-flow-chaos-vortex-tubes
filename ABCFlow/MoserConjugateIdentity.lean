/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserMapDomains

/-! Exact finite algebra for the actual conjugacy residual. The subsequent
consumer must construct the conjugacy and discharge the linear equations. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological

def conjugate (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ))
    (f g : (ℂ × ℂ) → ℂ) (ν γ : ℝ) (p : ℂ × ℂ) : ℂ × ℂ :=
  e.symm (twistMap f g ν γ (e p))

def angularResidual (N : (ℂ × ℂ) → ℂ × ℂ) (ν γ : ℝ) (p : ℂ × ℂ) : ℂ :=
  (N p).1-p.1-(ν : ℂ)-(γ : ℂ)*p.2

def radialResidual (N : (ℂ × ℂ) → ℂ × ℂ) (p : ℂ × ℂ) : ℂ := (N p).2-p.2

theorem residual_eq_of_conjugacy {f g : (ℂ × ℂ) → ℂ} {ω γ ν : ℝ}
    {N : (ℂ × ℂ) → ℂ × ℂ} {p : ℂ × ℂ}
    (hconj : changeMap f g ω γ (N p)=twistMap f g ν γ (changeMap f g ω γ p))
    (hlinU : familyU f g ω γ (translate ω p)-familyU f g ω γ p-
      (γ : ℂ)*familyV f g ω γ p=f p)
    (hlinV : familyV f g ω γ (translate ω p)-familyV f g ω γ p=
      g p-mean (fun z => g (z,p.2))) :
    angularResidual N ν γ p=familyU f g ω γ (translate ω p)-familyU f g ω γ (N p)+
      f (changeMap f g ω γ p)-f p ∧
    radialResidual N p=familyV f g ω γ (translate ω p)-familyV f g ω γ (N p)+
      g (changeMap f g ω γ p)-g p+mean (fun z => g (z,p.2)) := by
  have hx := congrArg Prod.fst hconj
  have hy := congrArg Prod.snd hconj
  change (N p).1+familyU f g ω γ (N p)=
    p.1+familyU f g ω γ p+(ν : ℂ)+(γ : ℂ)*(p.2+familyV f g ω γ p)+
      f (changeMap f g ω γ p) at hx
  change (N p).2+familyV f g ω γ (N p)=p.2+familyV f g ω γ p+
    g (changeMap f g ω γ p) at hy
  constructor
  · unfold angularResidual
    linear_combination hx-hlinU
  · unfold radialResidual
    linear_combination hy-hlinV

end ABCFlow.Moser

