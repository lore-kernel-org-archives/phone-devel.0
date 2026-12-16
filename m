Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797454816;
	b=IVGb/Igpd955YNYJ9yMPbIwIaZ46e/pS0eDt6RKdBQzb2UNCPiSZN0niJvC2Oz/HqSTn
	 8xH/VhwklRRnbAVrX89llBFHqVxLADWYwwF5Rf6tQ8LO+EpARsd0yqw0sp9Q1L4GLHVxm
	 wLyEzN3DYlVhv6M9JZfuRwOj4fXJcRNkKJp4f2sNNKLF+TPKTVvlSBQjgYJlw8+1YfhQC
	 cr+qIwa0M/jGYZUNXPQG5AqSTGmbJ2TMG4DeQwaKqgHdRtC5I/Y2f8t5lmxTv9dckQSC9
	 411RkiqlugZBwUQcDcRh7Y7xbpF+7KWnrOarzNS+NkAnZ4SdgE2f9RcAri7fUk9wl8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454816;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/oLx38B3usT9nRoAM0ZDzpZcw3gRqo6Wg5huepQk6Os=;
	b=vcvSxrtkLjWaPtrdA71V0lcuj2kdbdWNob1g8KtGs8w+ouLG+XL1tCJ43tnRuqiwuj9P
	 GYOKCsXRJpmS35vdXLu88crfLspWIQInVLv12IoGPkfc5BqWUZM9bXWkkrNNZuDbocMsE
	 K5rm2InSLyVFcxnTZLE64AVoqe/de1AZTLMiYRhX6HxkOTZG0Ac7Qs05yQuJ3EFkruk36
	 oEGazIxGES6xB+Io9TjLC6G/Mff7IkCogbWv04lnWU1RIQFkjA/+f/b7sAIQpYAgUDPCh
	 Gt2Vez/j2RAXTDPyeGyYkt6zFZn9UtnMtd9vc/XQ5W+5Pi7Ud2qvy+EC5A2aT1gt3FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrON9r2W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F20606A69D;
	Wed, 16 Dec 2026 21:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrON9r2W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797454815;
	b=NoYBdXIuVGg19F+79yKry/J9WwIpy2dLgN+FkFcEh/O6yYrb184udfdYLhkqBgXRRVb8
	 BkhP7R4TAIPM4utismlUeFuyn5NeyO0bBUtabIYquOsnm6iNapIzeleUVFzLU4N3PI9VG
	 cPriPLWjeGNZ+ZhQl07ttivUU2Bh7ZU41k+07xMV7qpCzrqMUruWnij/9GeMUhfPenllF
	 m3AOLFwryvxukAjOlgNBbO5HcbKXGAr/YBtgdLeJg5sfIK2BQTkUzTp7EGx1ZFbo48hi4
	 vasclhzn+PVRFh4Ilew16QJRvN05AimviNUmSRAwfrDemd3YcpunJaTnnRk63m4DTUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797454815;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/oLx38B3usT9nRoAM0ZDzpZcw3gRqo6Wg5huepQk6Os=;
	b=r0/tweXpEdcltp67vbVBwgeIRXpCG5HbGmLGoTzIZwVSDsSa7p/uvbqVD6kBfEAUrgvM
	 DdIBcjIi+T1iofDTzbNB96OWwnT45JpwxVSJmOV47p3zw2GS3EbIVQjR5ja2aifuDa+J6
	 JdRyggDhXlDtabuYhYecXAOq6Yi7Rp6ZtsyicMv/5c2h4PeaDtzrEABkWxOA7tUEAxfmN
	 mdvLiM+Z6X4h/Pg3esPINGx7BgW1ZR41uWvI0LZgLPS0DH/tIkQNVNi7oiEG34yC5XQWu
	 VBZR0JA00rVcNEFtMiIsM0d/xM/pbbNy+C3sOA+KwjRXbf/HE9PcbCs/2gOyTymkK0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D7BA1F00936;
	Wed, 16 Dec 2026 21:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454815;
	bh=/oLx38B3usT9nRoAM0ZDzpZcw3gRqo6Wg5huepQk6Os=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PrON9r2WXod7Tje3ueQpZrU/O9rARWBM16cS9iTeZARshptf1eDbaJtLoYWEp7w5g
	 FJS3MxbwnnVlOfU6qv2+ZUUPunWCGrnTq3mY7oYsbFm86H54oY7bK2y7e4BpXFyUt+
	 F/NrflB7dToIMiMXeyBT/nst5QazIEZEQ6TDtNypSzxi29YVpl3NGMSEWrZBdp9OVI
	 gsm+Q67IoV0C2XhOkRrDK3/3ZoskWZAGRfkG0AkDrbXSTDvFhcxNIYq5WorGWKCny4
	 66EVQCribA2WHlGdVzcOcrTneBpd0xyw/Dkpm3Xs95idhVgqMoksPxVlaW0ozKMBdk
	 e4TxOHJI8ZY4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A6B8D54903;
	Wed, 16 Dec 2026 21:00:13 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Thu, 17 Dec 2026 02:30:14 +0530
Subject: [PATCH v3 05/16] ASoC: dt-bindings: Add MediaTek MT6983 AFE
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
Message-Id: <20261217-aries-audio-v3-5-d756b6ec56c3@yahoo.com>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
In-Reply-To: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, Stephan Gerhold <stephan@gerhold.net>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797454810; l=11723;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=2UMLYJw9RpuKhsrgf2TNoeTHHY9kv+7ywf7AFVMWJdk=;
 b=KqJaE2/NhaClEfgLao8AgqHxgQzq4LyabC3sHgtkRmuraiTONIRu6rRaIPsc4ti7tj67j5b1M
 ulsVc2tKJ2NCK/JBeJkfRqSLWC5wAHF4mIaV/+UE1bAYcI9/dy6M1lR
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
audio SRAM is referenced with the generic sram property.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/sound/mediatek,mt6983-audio.yaml      | 288 +++++++++++++++++++++
 1 file changed, 288 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt6983-audio.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt6983-audio.yaml
new file mode 100644
index 000000000000..5024ce244d5f
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt6983-audio.yaml
@@ -0,0 +1,288 @@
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
+  interrupts:
+    maxItems: 1
+
+  memory-region:
+    description: memory region for audio DMA buffers
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  sram:
+    maxItems: 1
+    description:
+      Phandle of the audio SRAM, used for the capture buffers.
+
+  mediatek,apmixedsys:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: The phandle of the mediatek apmixedsys controller
+
+  mediatek,topckgen:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: The phandle of the mediatek topckgen controller
+
+required:
+  - compatible
+  - clocks
+  - clock-names
+  - interrupts
+  - power-domains
+  - mediatek,apmixedsys
+  - mediatek,topckgen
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
+        sram = <&audio_sram>;
+        mediatek,apmixedsys = <&apmixedsys>;
+        mediatek,topckgen = <&topckgen>;
+    };

-- 
2.56.1


