Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436967;
	b=dd5KbAXoA0lfxjke4Lynsb4vZDeGZlvzOJO7WIRmB40vKD8N+bUpTm5ViERiqmJbGcH4
	 E7qYTvI+ltTn3sNRgrXm2iQ4uRUK5SQ797GdtqgEbI5GDtGfWhviQujfIcYpRMO/Lo+/+
	 mik9cU7Zfugs2cSFOZAsulcTLtmhaUo59hcjfJ24gdOPCV1K9cTuLMF+zXtVYAYJGyN+V
	 ekAvzSwX9lhVdLY1OTDmMwT+V9YJyXTwmhPe3aPgBomInusNw1AoRC21jH+M2c2QFRscH
	 B04pUY1P509prk7rnwrd8RX87dWIbg4bg8vHaHKLUEDGE9IU87otJf0uxt+h48zJ/Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436967;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ztYQ7m6GobUfG4LxraDpoDSRF0A8VqaXaE5JOkFf98=;
	b=TZDWbUZtVC/zmRdkWrPjwh/zDQVRVJBHJDYFbVl3ooltyHbYVVyTymR0MSvkDch1cORk
	 qUNnHVzu7HEBlKSo68kpVa9b5zqYedMFICjZaF+Q+e+8VT6YoXoa82yGSpHlCOToeoYK2
	 FHC21TF9c5QK/3z4lNz1ziUvnCDgdxP+xjutwLILFf2YJNnbC+OSpiWTBhX2Z4kRC7IAK
	 fDER/hIBUJLWVAr5XjAz+smqkmzkC8FjkM9qkxnaQoVN4v1/cHnHixqEfz1wqYg/IdY+w
	 1XJAJDS0WMqTBaJewlu8ogyAejP6P1b4on4KUdsafrau9VMtL91bWSA1PlvXSc85rOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCV7bVTE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E02606A324;
	Wed, 16 Dec 2026 16:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCV7bVTE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436966;
	b=Dd9k/iZ4qRmeoj/PnVuY3DI21U5pZ5pCgOaarj6mPSgIrHvnrLCLn4R6+03OMQrTya00
	 cZa0BaCL/1HIJwSvoiQt0sqRSXJLywPkFnSqybsVHNPFgkjPd6FuAEO1kmya+EPc9RdBQ
	 xuv+sTs44895zLfAh55Z9yf/EQP5Qseihb11Q8fi4KW33fJx+BpNVfMobiJGlPcmYo3Df
	 fmabw+qawFll7+fRpw94c8+JGCQtJy14GtBTczgDtzJg1O6zr+YcTxATFN1ObScSojPO0
	 K6FmG1StGzMWNd/48kkS1h6h9XNqEffxtsCYVYVtMxmA6taG0Ky3Bx80YSmKvHtcsCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436966;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ztYQ7m6GobUfG4LxraDpoDSRF0A8VqaXaE5JOkFf98=;
	b=LTHg4dgd0g07+cMYvftqq4WQVwPBPwlM7MDLmSoiXi1sQtExfwZCpN6an9KPf8maaZsI
	 qgEIK7yuhOU/sXAzKMmeemNtoZ70BP8EwkSO8dqZ0QSOV4ZtPIyzFTOhjFMIW0qikQgY9
	 2VTPkBUlcgAozXBWDpAa9mBWcHfQDuf0ldA9TXl5CC+am4IPF+XFMnwmsKlM2fPxSLSVD
	 u1w4j5HNDM/kSRm7vmqlkojnAtynGlc7xaU9oy6yJ/SZHdac4Qgcl0FxBg2IFcvopdvj+
	 zDYS14bLwmHTV2aMf6uxALADujWyM+uY7eYGUiFaTGZMBd317vLxNYdw+Z6SXkxPsEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 541B81F01569;
	Wed, 16 Dec 2026 16:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436966;
	bh=9ztYQ7m6GobUfG4LxraDpoDSRF0A8VqaXaE5JOkFf98=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NCV7bVTE0x5wcYKhOw2/dQL5JLulAG8Qlr0RumPDbB2+RS9JoBS66wzSf/NcQG4N1
	 k6VyFG3a32l3/B7xCr1ymt3WGWEDU1Ul0SlwADtfk0y/bWrMFYi3fGWKjPeuN6ddsD
	 hwt2/hpCnU/rKW18PPamdtg9Mkkp6Bnc/k0BWS0Dw3HRRza39iZCoSomcuVFK9j/fI
	 EE+Yk0TU/A1NgkTt1qceww7RtUyfoffX11XKp9f02XnE543Y630p/mwpg30mlfCMR9
	 wzoB3MPrNivzfFP0Lr8DOXQwGD5yAqHfaNOIKyHmchM8h/0cHu0XZ73javyUF+R+/1
	 6ILCNLbwR0lWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE171547D9;
	Wed, 16 Dec 2026 16:02:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 21:32:46 +0530
Subject: [PATCH v2 06/14] ASoC: dt-bindings: Add MediaTek MT6983 sound card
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
Message-Id: <20261216-aries-audio-v2-6-1bfa21fab238@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=3400;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=N+yD2bOAQAeALmSTWfrKuia1IdFxsr2uSE8QWMu7GTI=;
 b=XkBTChIPmiNOMhFBNxjNCI17xKkTB7k8cEpVmepYFI+JwfRv9guuzmiOKrmghVccnXUlhk6j+
 yLuNqU2pNIiBN0I3z/WUPWO07rC7BzKQjyFdmV5s2XTVYRL0pR4/PAT
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the sound card of MT6983 (Dimensity 9000) boards with speaker
amplifiers on the enhanced TDM output and analog microphones on an
MT6338 codec.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/sound/mediatek,mt6983-sound.yaml      | 109 +++++++++++++++++++++
 1 file changed, 109 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt6983-sound.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt6983-sound.yaml
new file mode 100644
index 000000000000..fe4a504a2ba0
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt6983-sound.yaml
@@ -0,0 +1,109 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/mediatek,mt6983-sound.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6983 ASoC sound card
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  Sound card of MediaTek Dimensity 9000 (MT6983) boards with speaker
+  amplifiers on the enhanced TDM output, and analog microphones on an
+  MT6338 codec.
+
+allOf:
+  - $ref: sound-card-common.yaml#
+
+properties:
+  compatible:
+    const: mediatek,mt6983-sound
+
+  mediatek,platform:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: The phandle of the MT6983 AFE.
+
+patternProperties:
+  "^dai-link-[0-9]+$":
+    type: object
+    description:
+      Container for dai-link level properties and CODEC sub-nodes.
+
+    properties:
+      link-name:
+        description:
+          Name of the back end dai-link whose parameters this node updates.
+        enum:
+          - ADDA_IN_BE
+          - ETDM_OUT_BE
+
+      codec:
+        description: Holds the codec DAIs of the link.
+        type: object
+        additionalProperties: false
+        properties:
+          sound-dai:
+            minItems: 1
+            maxItems: 4
+        required:
+          - sound-dai
+
+      dai-format:
+        description: Audio format.
+        enum:
+          - i2s
+          - right_j
+          - left_j
+          - dsp_a
+          - dsp_b
+
+      mediatek,clk-provider:
+        $ref: /schemas/types.yaml#/definitions/string
+        description: Indicates the dai-link clock master.
+        enum:
+          - cpu
+          - codec
+
+    additionalProperties: false
+
+    required:
+      - link-name
+      - codec
+
+required:
+  - compatible
+  - mediatek,platform
+  - audio-routing
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    sound {
+        compatible = "mediatek,mt6983-sound";
+        model = "OnePlus-Pad";
+        audio-routing = "Speakers", "Speaker 34 OUT",
+                        "Speakers", "Speaker 35 OUT",
+                        "AIN0", "Internal Mic";
+        mediatek,platform = <&afe>;
+
+        dai-link-0 {
+            link-name = "ETDM_OUT_BE";
+            dai-format = "dsp_a";
+            mediatek,clk-provider = "cpu";
+
+            codec {
+                sound-dai = <&speaker_amp_34>, <&speaker_amp_35>;
+            };
+        };
+
+        dai-link-1 {
+            link-name = "ADDA_IN_BE";
+
+            codec {
+                sound-dai = <&audio_codec>;
+            };
+        };
+    };

-- 
2.56.1


