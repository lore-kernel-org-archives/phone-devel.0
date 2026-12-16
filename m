Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436966;
	b=L5cOmku8guPDNmvjvtVRoRb0JN9B3HhmurjNUHDAzusksvlK5/gkR9w50cE0MZ15pm/7
	 VXwSyH1X7X+fOZOI3XfuHU6LM8NneNOvwO+zDqcvem91tmdDLrdAjcSasm8Tt6BeNBwe1
	 iyDaOhUFQapiJ96ew9Y+4zENy6hkZTh6AJheRrNpAbTXWYuAbeDZbDtPlK4o0uF0ITlTl
	 SehDbG7xvN+6YE+PF+5HpbTfmPOz9fCu0d9VCkj0hxj8+C/g0J6SMpEET+CfIaqlvqnNf
	 CsdEr/cHhO+JH7+R3pf7/UMWHO2fOpAYRYdfsSKffkpoaFABvxsr3gNz7S1Hd8YgDUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436966;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5G4VsOfJDSbpGSORGt04wywZLInPgEUT+5Q6Se3VXbs=;
	b=WhmcL6/PZwr/zkp3Wgje1+QGnZPn77kM4AObS5twrClORCP0k0zjiZrEctoojGD1g2DO
	 IVuHk41RWiO/LbrxyK2ooGBjL6HItZybnnYMuQyQiQjrE86o9w1kzgU4720P/lq+ozg3k
	 gonqKlrl4VYaMsLnGpGdUEJiYojLY5VBEUS6VslVOnUbJHkLSwrFRTAqeBk0BZfC06mqt
	 HRZ3AlMTFRIX0koM86phb8D61UyGVdD/YO1PWCanDZ1msKZ8ffDLky4MMKKgh0+B5zUJo
	 J06WtZiXmB4eJWT0M689Pk7cRLdOeHIxciz1i6/rX5sgBEAsgn+xSBl5npXp2zgIcOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YI108MUw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E623606A685;
	Wed, 16 Dec 2026 16:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YI108MUw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436966;
	b=zqMZdCbz7RJzXhXub8NP3mg/GH2Z+yo6su4lOGrzF5DIvYhJsxMc1EYBFjOgRScqqkv2
	 kZHA9k4YflI46HdNUDul1XGGdCV5hIY4CN+oDog19rx9udXEEigd8RDMBUvWdfcJvgWZC
	 QqC85q49W3eSK65EyMKSESAx+tRyk+UoFJ1ZSQ0rj7cfvKPvdKw4K5/EtXmOrsPsWUPkm
	 88EmqCOT8VAdVAlmRl+dmjI+xXNkyh0Rl98uugAGlblXENxubKQjJKUzVbTmH+buPlNfC
	 MCGcU6Aaam5Niekn05LCupVua/AgnFteO69GBIpBHMfAJc3WMGdz/UlfyLNf3KtCUxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436966;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5G4VsOfJDSbpGSORGt04wywZLInPgEUT+5Q6Se3VXbs=;
	b=q+HP1Q31luoyctfA/lYXxCc58Wqfj1q6pnOG/tzcGOaPKDmBMAmDNwMHZLDfp7DiISLj
	 t0tjtr6YTulDGhH4uqE75Rkczy5cwb88c4JJKkL8/BSNRmxGfw0sq4jNG0+tmDcy/eoAX
	 OZxi2VH8FzMgoSWWPrRV8HooUIMyMDqpA7E8nDSKKhvntzoO8VRGVmRk517vBiTz2eip2
	 o5jjvlwN742PQeLh2d531vnCdnxyA3RSKUWjK+thcjvxDcpKf8VA4xodRCyMmKjQQEbKR
	 wLc1XvzyZThKkSPP/ufNQUumKvSwp9HjmdjvcrIGMv9ANkqPV9jlyuWGpDP1NFQP+bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 90EB61F01568;
	Wed, 16 Dec 2026 16:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436966;
	bh=5G4VsOfJDSbpGSORGt04wywZLInPgEUT+5Q6Se3VXbs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YI108MUw6w8pJ4EFvcgx5qmn1ENck2PrsKYs71UDXtKBx0UJawbxBC9wamhRxAfpl
	 o4Pdy8gebGFkFH7Y8hRBQIs3aBkj3WL/H0S7SVdKn3QEHTK6K320sodzJXgcozkQzr
	 5NbQcPo0HD/4FNSCfDrEAf8LAn76yELpBO0DhZfskdiQs5A5v37qfQy4krDRAW7gG0
	 7NTLvdMV5JMmgntbu1kOqX33YvhAFWz3njGU3mXsYt6FYytE7JeuXzwRCohGpeWiJC
	 IaRfXFRCf76lpWFyyfLiWuANodqOSHSnadTo4dJPGxAHYOwLI3U/RqfaBLucA6OncA
	 VG1oKe2fLIZuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1AFCD547CD;
	Wed, 16 Dec 2026 16:02:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 21:32:43 +0530
Subject: [PATCH v2 03/14] ASoC: dt-bindings: Add MediaTek MT6983 AFE
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-aries-audio-v2-3-1bfa21fab238@yahoo.com>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
In-Reply-To: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, Stephan Gerhold <stephan@gerhold.net>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=11761;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=RwLqbk7VlLkkyN2O6xrcYVJB+VjLbSJ3uMKqxttjgok=;
 b=QRumZnAMB9kUFss03hWHyNxMTilewW9coIdO3OY4nVKuV2H9An5ycvFSiHsYfXIDzibIf+W5J
 wcgWKjsJuQiDKkUkcHtnpvspcN8z2PPULbelhoVPAnbVY6OB8fLvJhN
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The AFE of the MT6983 (Dimensity 9000) is close to the MT8192 one, but
it has no audiosys reset, its bus DCM isn't controlled in infracfg, it
has no infracfg audio clocks, and it has an audio SRAM for its capture
buffers.

Its clock list is the MT8192 one without the two infracfg clocks in the
middle of it (aud_infra_clk and aud_infra_26m_clk), so describe it in
its own schema rather than as a variant of the MT8192 one. The clock
names are kept from MT8192, as the AFE driver is shared with it. The
audio SRAM is referenced with an iram phandle, as in the coda and
tegra-vde bindings.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/sound/mediatek,mt6983-audio.yaml      | 287 +++++++++++++++++++++
 1 file changed, 287 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt6983-audio.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt6983-audio.yaml
new file mode 100644
index 000000000000..dfc3bd16e126
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt6983-audio.yaml
@@ -0,0 +1,287 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/mediatek,mt6983-audio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6983 AFE PCM controller
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The audio front end of the MediaTek MT6983 (Dimensity 9000), a variant
+  of the MT8192 one. Its registers are in the audsys syscon, the parent
+  node, which also provides the audio clock gates.
+
+properties:
+  compatible:
+    const: mediatek,mt6983-audio
+
+  interrupts:
+    maxItems: 1
+
+  memory-region:
+    description: memory region for audio DMA buffers
+    maxItems: 1
+
+  mediatek,apmixedsys:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: The phandle of the mediatek apmixedsys controller
+
+  mediatek,topckgen:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: The phandle of the mediatek topckgen controller
+
+  power-domains:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: AFE clock
+      - description: ADDA DAC clock
+      - description: ADDA DAC pre-distortion clock
+      - description: ADDA ADC clock
+      - description: ADDA6 ADC clock
+      - description: Audio low-jitter 22.5792m clock
+      - description: Audio low-jitter 24.576m clock
+      - description: Audio PLL1 tuner clock
+      - description: Audio PLL2 tuner clock
+      - description: Audio Time-Division Multiplexing interface clock
+      - description: ADDA ADC Sine Generator clock
+      - description: audio Non-LE clock
+      - description: Audio DAC High-Resolution clock
+      - description: Audio High-Resolution ADC clock
+      - description: Audio High-Resolution ADC SineGen clock
+      - description: Audio ADDA6 High-Resolution ADC clock
+      - description: Tertiary ADDA DAC clock
+      - description: Tertiary ADDA DAC pre-distortion clock
+      - description: Tertiary ADDA DAC Sine Generator clock
+      - description: Tertiary ADDA DAC High-Resolution clock
+      - description: Mux for audio clock
+      - description: Mux for audio internal bus clock
+      - description: Mux main divider by 4
+      - description: Primary audio mux
+      - description: Primary audio PLL
+      - description: Secondary audio mux
+      - description: Secondary audio PLL
+      - description: Primary audio en-generator clock
+      - description: Primary PLL divider by 4 for IEC
+      - description: Secondary audio en-generator clock
+      - description: Secondary PLL divider by 4 for IEC
+      - description: Mux selector for I2S port 0
+      - description: Mux selector for I2S port 1
+      - description: Mux selector for I2S port 2
+      - description: Mux selector for I2S port 3
+      - description: Mux selector for I2S port 4
+      - description: Mux selector for I2S port 5
+      - description: Mux selector for I2S port 6
+      - description: Mux selector for I2S port 7
+      - description: Mux selector for I2S port 8
+      - description: Mux selector for I2S port 9
+      - description: APLL1 and APLL2 divider for I2S port 0
+      - description: APLL1 and APLL2 divider for I2S port 1
+      - description: APLL1 and APLL2 divider for I2S port 2
+      - description: APLL1 and APLL2 divider for I2S port 3
+      - description: APLL1 and APLL2 divider for I2S port 4
+      - description: APLL1 and APLL2 divider for IEC
+      - description: APLL1 and APLL2 divider for I2S port 5
+      - description: APLL1 and APLL2 divider for I2S port 6
+      - description: APLL1 and APLL2 divider for I2S port 7
+      - description: APLL1 and APLL2 divider for I2S port 8
+      - description: APLL1 and APLL2 divider for I2S port 9
+      - description: Top mux for audio subsystem
+      - description: 26MHz clock for audio subsystem
+
+  clock-names:
+    items:
+      - const: aud_afe_clk
+      - const: aud_dac_clk
+      - const: aud_dac_predis_clk
+      - const: aud_adc_clk
+      - const: aud_adda6_adc_clk
+      - const: aud_apll22m_clk
+      - const: aud_apll24m_clk
+      - const: aud_apll1_tuner_clk
+      - const: aud_apll2_tuner_clk
+      - const: aud_tdm_clk
+      - const: aud_tml_clk
+      - const: aud_nle
+      - const: aud_dac_hires_clk
+      - const: aud_adc_hires_clk
+      - const: aud_adc_hires_tml
+      - const: aud_adda6_adc_hires_clk
+      - const: aud_3rd_dac_clk
+      - const: aud_3rd_dac_predis_clk
+      - const: aud_3rd_dac_tml
+      - const: aud_3rd_dac_hires_clk
+      - const: top_mux_audio
+      - const: top_mux_audio_int
+      - const: top_mainpll_d4_d4
+      - const: top_mux_aud_1
+      - const: top_apll1_ck
+      - const: top_mux_aud_2
+      - const: top_apll2_ck
+      - const: top_mux_aud_eng1
+      - const: top_apll1_d4
+      - const: top_mux_aud_eng2
+      - const: top_apll2_d4
+      - const: top_i2s0_m_sel
+      - const: top_i2s1_m_sel
+      - const: top_i2s2_m_sel
+      - const: top_i2s3_m_sel
+      - const: top_i2s4_m_sel
+      - const: top_i2s5_m_sel
+      - const: top_i2s6_m_sel
+      - const: top_i2s7_m_sel
+      - const: top_i2s8_m_sel
+      - const: top_i2s9_m_sel
+      - const: top_apll12_div0
+      - const: top_apll12_div1
+      - const: top_apll12_div2
+      - const: top_apll12_div3
+      - const: top_apll12_div4
+      - const: top_apll12_divb
+      - const: top_apll12_div5
+      - const: top_apll12_div6
+      - const: top_apll12_div7
+      - const: top_apll12_div8
+      - const: top_apll12_div9
+      - const: top_mux_audio_h
+      - const: top_clk26m_clk
+
+  iram:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle of the audio SRAM pool, used for the capture buffers.
+
+required:
+  - compatible
+  - interrupts
+  - mediatek,apmixedsys
+  - mediatek,topckgen
+  - power-domains
+  - clocks
+  - clock-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    audio-controller {
+        compatible = "mediatek,mt6983-audio";
+        clocks = <&audsys 0>,
+                 <&audsys 7>,
+                 <&audsys 8>,
+                 <&audsys 6>,
+                 <&audsys 18>,
+                 <&audsys 1>,
+                 <&audsys 2>,
+                 <&audsys 4>,
+                 <&audsys 3>,
+                 <&audsys 5>,
+                 <&audsys 9>,
+                 <&audsys 10>,
+                 <&audsys 15>,
+                 <&audsys 16>,
+                 <&audsys 17>,
+                 <&audsys 19>,
+                 <&audsys 22>,
+                 <&audsys 23>,
+                 <&audsys 24>,
+                 <&audsys 25>,
+                 <&topckgen 100>,
+                 <&topckgen 101>,
+                 <&topckgen 12>,
+                 <&topckgen 124>,
+                 <&apmixedsys 6>,
+                 <&topckgen 126>,
+                 <&apmixedsys 7>,
+                 <&topckgen 118>,
+                 <&topckgen 1>,
+                 <&topckgen 119>,
+                 <&topckgen 4>,
+                 <&topckgen 154>,
+                 <&topckgen 155>,
+                 <&topckgen 156>,
+                 <&topckgen 157>,
+                 <&topckgen 158>,
+                 <&topckgen 159>,
+                 <&topckgen 160>,
+                 <&topckgen 161>,
+                 <&topckgen 162>,
+                 <&topckgen 163>,
+                 <&topckgen 164>,
+                 <&topckgen 165>,
+                 <&topckgen 166>,
+                 <&topckgen 167>,
+                 <&topckgen 168>,
+                 <&topckgen 174>,
+                 <&topckgen 169>,
+                 <&topckgen 170>,
+                 <&topckgen 171>,
+                 <&topckgen 172>,
+                 <&topckgen 173>,
+                 <&topckgen 131>,
+                 <&clk26m>;
+        clock-names = "aud_afe_clk",
+                      "aud_dac_clk",
+                      "aud_dac_predis_clk",
+                      "aud_adc_clk",
+                      "aud_adda6_adc_clk",
+                      "aud_apll22m_clk",
+                      "aud_apll24m_clk",
+                      "aud_apll1_tuner_clk",
+                      "aud_apll2_tuner_clk",
+                      "aud_tdm_clk",
+                      "aud_tml_clk",
+                      "aud_nle",
+                      "aud_dac_hires_clk",
+                      "aud_adc_hires_clk",
+                      "aud_adc_hires_tml",
+                      "aud_adda6_adc_hires_clk",
+                      "aud_3rd_dac_clk",
+                      "aud_3rd_dac_predis_clk",
+                      "aud_3rd_dac_tml",
+                      "aud_3rd_dac_hires_clk",
+                      "top_mux_audio",
+                      "top_mux_audio_int",
+                      "top_mainpll_d4_d4",
+                      "top_mux_aud_1",
+                      "top_apll1_ck",
+                      "top_mux_aud_2",
+                      "top_apll2_ck",
+                      "top_mux_aud_eng1",
+                      "top_apll1_d4",
+                      "top_mux_aud_eng2",
+                      "top_apll2_d4",
+                      "top_i2s0_m_sel",
+                      "top_i2s1_m_sel",
+                      "top_i2s2_m_sel",
+                      "top_i2s3_m_sel",
+                      "top_i2s4_m_sel",
+                      "top_i2s5_m_sel",
+                      "top_i2s6_m_sel",
+                      "top_i2s7_m_sel",
+                      "top_i2s8_m_sel",
+                      "top_i2s9_m_sel",
+                      "top_apll12_div0",
+                      "top_apll12_div1",
+                      "top_apll12_div2",
+                      "top_apll12_div3",
+                      "top_apll12_div4",
+                      "top_apll12_divb",
+                      "top_apll12_div5",
+                      "top_apll12_div6",
+                      "top_apll12_div7",
+                      "top_apll12_div8",
+                      "top_apll12_div9",
+                      "top_mux_audio_h",
+                      "top_clk26m_clk";
+        interrupts = <GIC_SPI 448 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&spm 13>;
+        mediatek,apmixedsys = <&apmixedsys>;
+        mediatek,topckgen = <&topckgen>;
+    };

-- 
2.56.1


