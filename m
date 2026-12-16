Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436965;
	b=k3QTACS8npd647+KQEYDsDIPsoSnbhTxTudVk/uK9BM/t8AbpUVlWdXs2lZU+fq1CFsW
	 s+/sVpFDcSO1UpXS39QC71Gbyxe3Cr3Y4HpYya83eAA24kLzW0l44PvkW6fwlCdPGco2f
	 UQ8kBz29qYvEU2HuuMOp6nTqqJ8yvLTFjd1BapvEaK2kiG9HFa/xpHxO7uj+HcmAsyhYy
	 pmjvxJVKM2QDugvdzLq4SiGyhj3nKCUmQ8yYUnAn90YT894YlORdqfcqpQEDYUJ81O7PP
	 lVrTNAl2MxH7VFhfMzug1naUG0sKEvvTZCVyVI/j9AQhXFFGx+4Xi2Zbu44tjMHzOTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436965;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ohzG6g6ihQV6PRheYgTzIg/PLTQa3zBg5DxC2w/a/HA=;
	b=XNNJkQ4u9kqQxcUB53J0xWVw70pyCgXGwAdwviUsSi1R4BC98zSm4Joc2/9DidNErbtQ
	 D+eMZR3gtHRltIuIQMUyqluSHDUmn+xCY9xuwe5MLr2y2zQ4uu4nyHeOOpkSZbWBMPEge
	 yAgxDjNe9fkb5Ed7dS4l8kV6vmDmMcFtue9r5IHGg7kXaDltUNnt9kM2AJeA1PX716xbA
	 EU6n/1jx3Sn8KG+dQUzdPZUtOwv5FQg3yTU3cXE2UH+fxSAB8eH6nkqarEmsLwnxEKKNt
	 6xg2bu0HYLRq8Z7+2oP3D2HUZtPpplFFPmUU8px23D+CyOjLaYEu/FyYGF3spq8UQrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbAqgU7T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F4C606A339;
	Wed, 16 Dec 2026 16:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbAqgU7T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436965;
	b=y+j0XJWQ7JUFynQRz1uPDHqLhpi6g25k/woawTLkJp0F2G/uYtEE6pcDM0LpYNSK/h3C
	 Ef7y2lqlVM+WgXc0Vy0bVZXPzllrLUewwUlxsuq1NlNCZdYx5vgS2F2pjP35W3IZhSQFb
	 +QVDd+sD5TpjvCsoie18XVCjwsy/ZuS8ofSVrD7VBROaGKxWMuJB7+xpeXEABAOjElsrt
	 meu8aWC3njFZM+wnMkb5jd8Rszpcg8DRk9FjftKagbMHgp+zCv1fEQB5+F11eDbB1YfJ8
	 R2ZTyKjEux3ECrYL8fVPEzWN8JvUjWGdD+pdVByrM5bBYJwnKNkrtOdXgeqhE2aok0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436965;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ohzG6g6ihQV6PRheYgTzIg/PLTQa3zBg5DxC2w/a/HA=;
	b=TXKsa9summ1vTDviAjxAVvhFuCatwCmd1Vl1+sZiTrb5RqQcwpaGBXbirvU/BBxqEAOx
	 DkBS2nM2F4/BvY2NqcBiZxJWFcbpT2TK2gOu1q1VL7l/TRk2fJOXA0vQm6DXJG829v7hG
	 smTsRUBkk8OiooTaEeL4IQmP1kusdUi1AwxaMz8ThXr06OFQ5eemeRpJ9QjsQt3vttUxY
	 YYFSnY8Wd5KmSsD63tkDB52R+LowehwWul1Dnb/6gO8iPh3oBqtE0g+3BB8eKhCO4mIVZ
	 rlUU6Gd4jFtthNZG6ZzLWQUzA86wEoa6B6Cv1OxHyhuKslNV6DCZ6tnOPC4X3BHbIsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C7D221F00936;
	Wed, 16 Dec 2026 16:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436965;
	bh=ohzG6g6ihQV6PRheYgTzIg/PLTQa3zBg5DxC2w/a/HA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mbAqgU7T6K4c2q/Y/wPQ+WxAZLKEarlCXLr0hyrOEvM/fctkisLv0m1pKd8yFiRFc
	 wH89K6yIaSTdd0OMzrYV0JhZb68TvaQoxOk++RxcxUWQQUFM0+zroEsFZEdH4EI5a5
	 Ncurj6NLMpbrTEP+XGzQVAopZ1/nzNYT8Y/QPQ8+0aLrOvNvr0EtKwdwV7gXmIEySF
	 dnN9sK753ml9pZbcp9VgJ+Dy0LJuNCkyp1IGxGNwl4DpwFWrEXqO8RnzkdeCXliz4J
	 vy+URK+XbwBgcJLgZ//CxQFzSnyxtFX9IldKVR3zRXlYnWw23jVv8S1S7IhcTlURdE
	 Jd3RBCBozFCfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 52A9E547D1;
	Wed, 16 Dec 2026 16:02:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 21:32:44 +0530
Subject: [PATCH v2 04/14] ASoC: dt-bindings: Add MediaTek MT6338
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
Message-Id: <20261216-aries-audio-v2-4-1bfa21fab238@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=2144;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=ma2eZQIcVmGrZxdl+bemrL3fMZWkht9OP9dtWkDng1I=;
 b=ygfXTvQLTB4bRM4nVSRgANcSCvMHmlEdfT2dkAMJpy5AgrgEAC8C8xJ5t13B6TGh7myaFK12F
 pKVp4w8toR9Atg+Qauhbnf4UKszedzHXu3W79tfZ2UaVQ396tqkJZlE
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the MT6338 audio codec found on MT6983 (Dimensity 9000) boards. It
is controlled over I2C, and returns its analog microphone inputs to the
AFE of the SoC over MTKAIF.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../devicetree/bindings/sound/mediatek,mt6338.yaml | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt6338.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt6338.yaml
new file mode 100644
index 000000000000..f60da7e199d2
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt6338.yaml
@@ -0,0 +1,61 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/mediatek,mt6338.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6338 Audio Codec
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The MT6338 is an audio codec controlled over I2C, found on boards with
+  the MediaTek Dimensity 9000 (MT6983). Its analog microphone inputs are
+  returned to the AFE of the SoC over the MTKAIF interface.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    const: mediatek,mt6338
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: 26 MHz audio reference clock
+
+  '#sound-dai-cells':
+    const: 0
+
+  mediatek,micbias0-microvolt:
+    description: Output voltage of microphone bias 0.
+    enum: [1700000, 1800000, 1900000, 2000000,
+           2100000, 2500000, 2600000, 2700000]
+    default: 1700000
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - '#sound-dai-cells'
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        audio-codec@6b {
+            compatible = "mediatek,mt6338";
+            reg = <0x6b>;
+            clocks = <&audio_xo>;
+            #sound-dai-cells = <0>;
+            mediatek,micbias0-microvolt = <2700000>;
+        };
+    };

-- 
2.56.1


