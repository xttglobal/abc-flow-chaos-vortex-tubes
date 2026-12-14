/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HistoricalWindowHeight
import ABCFlow.HistoricalDepartureData
import ABCFlow.HistoricalLeg0Heights
import ABCFlow.HistoricalLeg2Heights
import ABCFlow.HistoricalLeg3Heights
import ABCFlow.HistoricalLeg4Heights
import ABCFlow.HistoricalLeg5Heights
import ABCFlow.HistoricalLeg6Heights
import ABCFlow.HistoricalLeg7Heights
import ABCFlow.HistoricalLeg8Heights
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 16000000
namespace ABCFlow.HistoricalHeightData
open Set HistoricalCrossingSpeed HistoricalDepartureCertificate
def lower : ℚ := TrigInterval.piBounds.hi+14076005680455416/1000000000000000000
def upper : ℚ := 3*TrigInterval.piBounds.lo-29245901127303852/10000000000000000000
def prefixTime : Fin 9 → Fin 4 → ℚ := ![HistoricalLeg0Heights.prefixTime,HistoricalLeg0Heights.prefixTime,HistoricalLeg2Heights.prefixTime,HistoricalLeg3Heights.prefixTime,HistoricalLeg4Heights.prefixTime,HistoricalLeg5Heights.prefixTime,HistoricalLeg6Heights.prefixTime,HistoricalLeg7Heights.prefixTime,HistoricalLeg8Heights.prefixTime]
def endpointUpper : Fin 9 → Fin 4 → ℚ := ![HistoricalLeg0Heights.endpointUpper,HistoricalLeg0Heights.endpointUpper,HistoricalLeg2Heights.endpointUpper,HistoricalLeg3Heights.endpointUpper,HistoricalLeg4Heights.endpointUpper,HistoricalLeg5Heights.endpointUpper,HistoricalLeg6Heights.endpointUpper,HistoricalLeg7Heights.endpointUpper,HistoricalLeg8Heights.endpointUpper]
def nearTrig : Fin 9 → TrigBoxes := ![{ sin := ![⟨(-355775776260661:ℚ)/1000000000000000,(186227299209387:ℚ)/250000000000000⟩,⟨(-210671133013177:ℚ)/500000000000000,(655963525525717:ℚ)/1000000000000000⟩,⟨(-528368175724649:ℚ)/1000000000000000,(10566836515057:ℚ)/20000000000000⟩], cos := ![⟨(147490402705607:ℚ)/200000000000000,(1116500093711789:ℚ)/1000000000000000⟩,⟨(-1126060565751273:ℚ)/1000000000000000,(-79748215931299:ℚ)/100000000000000⟩,⟨(-226199771101469:ℚ)/200000000000000,(-434497162885383:ℚ)/500000000000000⟩], winding := ![-1,1,1], reflect := ![false,true,true] },{ sin := ![⟨(-355775776260661:ℚ)/1000000000000000,(186227299209387:ℚ)/250000000000000⟩,⟨(-210671133013177:ℚ)/500000000000000,(655963525525717:ℚ)/1000000000000000⟩,⟨(-528368175724649:ℚ)/1000000000000000,(10566836515057:ℚ)/20000000000000⟩], cos := ![⟨(147490402705607:ℚ)/200000000000000,(1116500093711789:ℚ)/1000000000000000⟩,⟨(-1126060565751273:ℚ)/1000000000000000,(-79748215931299:ℚ)/100000000000000⟩,⟨(-226199771101469:ℚ)/200000000000000,(-434497162885383:ℚ)/500000000000000⟩], winding := ![-1,1,1], reflect := ![false,true,true] },{ sin := ![⟨(-177843055069413:ℚ)/500000000000000,(744811577207821:ℚ)/1000000000000000⟩,⟨(-421220723982231:ℚ)/1000000000000000,(163989488868329:ℚ)/250000000000000⟩,⟨(-21130888559547:ℚ)/40000000000000,(132061606082883:ℚ)/250000000000000⟩], cos := ![⟨(368757886910147:ℚ)/500000000000000,(1116458168927927:ℚ)/1000000000000000⟩,⟨(-1126022696473581:ℚ)/1000000000000000,(-797481938235523:ℚ)/1000000000000000⟩,⟨(-1130954166004739:ℚ)/1000000000000000,(-86903916143663:ℚ)/100000000000000⟩], winding := ![2,-2,1], reflect := ![false,true,true] },{ sin := ![⟨(-35574307770857:ℚ)/100000000000000,(74457044906737:ℚ)/100000000000000⟩,⟨(-84156515990311:ℚ)/200000000000000,(164099535856019:ℚ)/250000000000000⟩,⟨(-66025340187951:ℚ)/125000000000000,(264088678826059:ℚ)/500000000000000⟩], cos := ![⟨(737685507837089:ℚ)/1000000000000000,(279112956414181:ℚ)/250000000000000⟩,⟨(-562979100046291:ℚ)/500000000000000,(-398601606768547:ℚ)/500000000000000⟩,⟨(-1130921812094313:ℚ)/1000000000000000,(-86907162634741:ℚ)/100000000000000⟩], winding := ![1,-1,1], reflect := ![false,true,true] },{ sin := ![⟨(-178591740229359:ℚ)/500000000000000,(92854380232157:ℚ)/125000000000000⟩,⟨(-417032030944571:ℚ)/1000000000000000,(330682763099353:ℚ)/500000000000000⟩,⟨(-528324147935289:ℚ)/1000000000000000,(528298375540511:ℚ)/1000000000000000⟩], cos := ![⟨(738950414502521:ℚ)/1000000000000000,(1116764137118081:ℚ)/1000000000000000⟩,⟨(-1125581812793199:ℚ)/1000000000000000,(-99259810186627:ℚ)/125000000000000⟩,⟨(-565489214492691:ℚ)/500000000000000,(-43450745114547:ℚ)/50000000000000⟩], winding := ![0,0,1], reflect := ![false,true,true] },{ sin := ![⟨(-74318621326637:ℚ)/200000000000000,(722503632940679:ℚ)/1000000000000000⟩,⟨(-212241078702031:ℚ)/500000000000000,(162756622495477:ℚ)/250000000000000⟩,⟨(-105532304207781:ℚ)/200000000000000,(131918319351051:ℚ)/250000000000000⟩], cos := ![⟨(753397897162821:ℚ)/1000000000000000,(1119356405889619:ℚ)/1000000000000000⟩,⟨(800541844919691:ℚ)/1000000000000000,(28155824644271:ℚ)/25000000000000⟩,⟨(-1130677946844097:ℚ)/1000000000000000,(-869319014756247:ℚ)/1000000000000000⟩], winding := ![0,0,1], reflect := ![false,false,true] },{ sin := ![⟨(-92994184883513:ℚ)/250000000000000,(362721291705259:ℚ)/500000000000000⟩,⟨(-53762716895421:ℚ)/125000000000000,(3232728890181:ℚ)/5000000000000⟩,⟨(-105838498681149:ℚ)/200000000000000,(529161046517803:ℚ)/1000000000000000⟩], cos := ![⟨(37571954383959:ℚ)/50000000000000,(559920673100989:ℚ)/500000000000000⟩,⟨(-563601805100989:ℚ)/500000000000000,(-803374679294389:ℚ)/1000000000000000⟩,⟨(-565691466217561:ℚ)/500000000000000,(-434304458828629:ℚ)/500000000000000⟩], winding := ![0,2,1], reflect := ![false,true,true] },{ sin := ![⟨(-35809221272397:ℚ)/100000000000000,(148723885293437:ℚ)/200000000000000⟩,⟨(-21137031324223:ℚ)/50000000000000,(6555509803663:ℚ)/10000000000000⟩,⟨(-132290624349071:ℚ)/250000000000000,(264564306104331:ℚ)/500000000000000⟩], cos := ![⟨(184611885693227:ℚ)/250000000000000,(558583453187209:ℚ)/500000000000000⟩,⟨(-1126421210477767:ℚ)/1000000000000000,(-398886113283939:ℚ)/500000000000000⟩,⟨(-565684154109917:ℚ)/500000000000000,(-27144465950943:ℚ)/31250000000000⟩], winding := ![-1,3,1], reflect := ![false,true,true] },{ sin := ![⟨(-89021819011741:ℚ)/250000000000000,(744852193755673:ℚ)/1000000000000000⟩,⟨(-421541331070723:ℚ)/1000000000000000,(655978628392407:ℚ)/1000000000000000⟩,⟨(-264263438060323:ℚ)/500000000000000,(264249724238073:ℚ)/500000000000000⟩], cos := ![⟨(36875264515611:ℚ)/50000000000000,(1116602653925769:ℚ)/1000000000000000⟩,⟨(-563061763266921:ℚ)/500000000000000,(-99684863987133:ℚ)/125000000000000⟩,⟨(-1131072739560931:ℚ)/1000000000000000,(-434460080394173:ℚ)/500000000000000⟩], winding := ![-2,4,1], reflect := ![false,true,true] }]
theorem near_valid (e : Fin 9) :
    (nearTrig e).Valid (fun i => ((event e).tubeBox i).pad (1/2)) ∧
      0 ≤ (((nearTrig e).sin 1).add ((nearTrig e).cos 0)).lo := by
  fin_cases e <;> decide +kernel
def Compatible (b : Fin 2) (q : Fin 4) : Prop := if b=0 then q.val<2 else 2≤q.val
instance (b : Fin 2) (q : Fin 4) : Decidable (Compatible b q) := by unfold Compatible; infer_instance
theorem finite (e : Fin 9) (b : Fin 2) (q : Fin 4) (hq : Compatible b q) :
    (event e).left ≤ (HistoricalCrossingDomains.poststart e b).hi ∧
    lower ≤ ((event e).leftBox 2).lo-2*((HistoricalCrossingDomains.poststart e b).hi-(event e).left) ∧
    (HistoricalCrossingDomains.prewindow e b).lo=0 ∧
    (event e).left-1/4 ≤ prefixTime e q ∧
    (HistoricalCrossingDomains.prewindow e b).hi ≤ (event e).left ∧
    (HistoricalCrossingDomains.crossing e b).lo=(HistoricalCrossingDomains.prewindow e b).hi ∧
    (event e).left ≤ (HistoricalCrossingDomains.crossing e b).hi ∧
    endpointUpper e q-(EventWindowTimeExtension.speedBox (event e) (extension e b)).lo*
      ((event e).left-(HistoricalCrossingDomains.prewindow e b).hi) ≤ upper := by
  fin_cases e <;> fin_cases b <;> fin_cases q <;> norm_num [Compatible] at hq <;> decide +kernel
theorem middle_lower (e : Fin 9) (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q))
    {t : ℝ} (ht : t ∈ Ioc (1/8) ((event e).left:ℝ)) :
    (lower:ℝ) ≤ coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u) 2 := by
  fin_cases e
  · exact HistoricalLeg0Heights.middle_lower q hu ht
  · exact HistoricalLeg0Heights.middle_lower q hu ht
  · exact HistoricalLeg2Heights.middle_lower q hu ht
  · exact HistoricalLeg3Heights.middle_lower q hu ht
  · exact HistoricalLeg4Heights.middle_lower q hu ht
  · exact HistoricalLeg5Heights.middle_lower q hu ht
  · exact HistoricalLeg6Heights.middle_lower q hu ht
  · exact HistoricalLeg7Heights.middle_lower q hu ht
  · exact HistoricalLeg8Heights.middle_lower q hu ht
theorem prefix_upper (e : Fin 9) (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q))
    {t : ℝ} (ht : t ∈ Icc 0 (prefixTime e q:ℝ)) :
    coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u) 2 ≤ (upper:ℝ) := by
  fin_cases e
  · exact HistoricalLeg0Heights.prefix_upper q hu ht
  · exact HistoricalLeg0Heights.prefix_upper q hu ht
  · exact HistoricalLeg2Heights.prefix_upper q hu ht
  · exact HistoricalLeg3Heights.prefix_upper q hu ht
  · exact HistoricalLeg4Heights.prefix_upper q hu ht
  · exact HistoricalLeg5Heights.prefix_upper q hu ht
  · exact HistoricalLeg6Heights.prefix_upper q hu ht
  · exact HistoricalLeg7Heights.prefix_upper q hu ht
  · exact HistoricalLeg8Heights.prefix_upper q hu ht
theorem endpoint_upper (e : Fin 9) (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q))
    : coverFlow ((event e).left:ℝ) ((Geometry.rectangles (Geometry.source e)).chart u) 2 ≤ (endpointUpper e q:ℝ) := by
  fin_cases e
  · exact HistoricalLeg0Heights.endpoint_upper q hu
  · exact HistoricalLeg0Heights.endpoint_upper q hu
  · exact HistoricalLeg2Heights.endpoint_upper q hu
  · exact HistoricalLeg3Heights.endpoint_upper q hu
  · exact HistoricalLeg4Heights.endpoint_upper q hu
  · exact HistoricalLeg5Heights.endpoint_upper q hu
  · exact HistoricalLeg6Heights.endpoint_upper q hu
  · exact HistoricalLeg7Heights.endpoint_upper q hu
  · exact HistoricalLeg8Heights.endpoint_upper q hu
end ABCFlow.HistoricalHeightData
