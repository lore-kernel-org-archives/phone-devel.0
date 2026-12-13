Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150897;
	b=t3fN3zRSqpnTn+SBzfblW31sfpk0et2AMFUi6Gztzze2W7rQHOMQksf0RNlo97Ohu/W/
	 G/MyRNETupnTy1CvYA7VAjfiXS0BKn3bBupP3E8TG94duncCyr6vQQJ4XOMAdnKCn2bqp
	 UlEKgwz9ZD0g2GmPDlcqODEn1TUASsKaEK2nEIZP91r0JvQR97TtT6pgGXYKl+bBvMBmj
	 xliXWArYnr8Ho69lBgbZ7jMB5ujO3xArWWwEtMxSo3pigVRgFjYoJsd52lmhXLTKNJ3IQ
	 8mT4Neku11Qs2sNVonGREvR9bOGT5w4HNNTCvS6gRbPe8dhpyxVXjEJRHSuSxFydT8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150897;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xCTdpqqu7IlfVKPnylA/kxT4h+4590njRNEbQTTHFmE=;
	b=wWjXXHRoXTPy2MR5fQ4n3vnXfax5YMqs/8LGI75aOlkqj/NuWx0o7VW8dKBqyrprdBqn
	 1xtkzx7xZfYG0RybWsXekncU8lj2FL4kqa3Ictxv+glieZ+fbcdWPnI/X39vY7VHJsEnp
	 vjk2IuKORV9LNbT1f8VNMfV+I/A7TmQ80uo6Piv/4BrFOOaXCaqwGrJ1jzlStp0QEhDXo
	 +FEWbYV1JuGZHQVW9YQkty1vsU/9fw2E+1q3b2BxF67jBjP+FF/2THDvO+0p8BhQkKaJD
	 5R1Ap7kaiBIn16gKvPcx/JLUsZcd+fy+YCiUwI7M7sgQVnPyvbpdAwS1Zs6M079O5Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1iY6bo0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE776606F191;
	Sun, 13 Dec 2026 08:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1iY6bo0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150897;
	b=gIWRQuWoyLEga3cO9Rfacb9DzoPTRz1Z0AgIve3fkDavs7ceKIlZ/3zoaBo5SgDy/u+X
	 jJjx/0H0xzDxxVsVcOz5KZ+8u9qVipHfz3JVqQHix5bYz+aH8zFi9NrUEEk7puMx9pdWr
	 vRkTSXhDGfbh3uKm5Oj5mSAW4g7Xf1PzQ6RI2/C7UY6GlPhhK3h2WkcZro2ZZanP+Mhbp
	 Q8xJvAdqYenzuyfe0jIQQIRrAb/pP9C79gNzYQ/QDBNICbXKtjRltmf5+DVQNW7h2FIIw
	 IdCLj7iMW792YkAX9ZDGppA27/wZ/VCquaQaKJyoR8uUEakc8EHnSVHG5XiTKx2iK/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150897;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xCTdpqqu7IlfVKPnylA/kxT4h+4590njRNEbQTTHFmE=;
	b=nMwcBTiondZ1ecUEqXI9eRaIMSp9taDVwdMFgF6rzoNrfq0USA2n2slkLQvP5j3qgHts
	 zbGSP30BwPqnv5rW+u5gTvdFjCKt9ieLmKrh4t4AHWm0/2ZuCaz1jT/FJ0rF3s+a/OJry
	 09JPou1YssptHEtSwnP+NRXyhA1fV4WyA0CRks5r3jeNnavNDYuBUz6EamZM6d1BPSK2M
	 AaNUCbVD2cKnpnruYJ56pUhNa+bVhNrM+cGBMMqpec1YwfNs3lAwglc7KF2GZqmr/Gdwt
	 uUH/p7/ai+DC1nAZZhmO5WFN3gnZkbmIR0dnt2W9lP6ezTx2E2V3vE27+lDmB01VPOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A81B81F01801;
	Sun, 13 Dec 2026 08:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150897;
	bh=xCTdpqqu7IlfVKPnylA/kxT4h+4590njRNEbQTTHFmE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V1iY6bo02psGAITGj44Ol/tTrKMiOku+UgT/ILgj2i++8L+oT4MPgoUqFF7eaqM/F
	 zWyue98AU+AmUpt6aa/U45EM3dDMBqAVQahWNNpLuR6npRl0eQ/v72FQu3fPqQMmv6
	 l1jyYsH5/dgp+OdSCD2rpQJT1CZjqKO8D5dukMg5PG7t51azF26JJcA/YcOipvrmqa
	 uLpXXaUfYDUGSjXMXHmhVSJ6TMr+tzoWU1Ol9Skbhaqi4Nd9N/BszxHF6btP2sOTNX
	 odesncmwpBScxpE3BVD4Fs77nsIVvOu02AYztYw6IlxLp/211lC7SD4E4tGwKAGfY3
	 FfRzcydr54aTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34EE5533A5;
	Sun, 13 Dec 2026 08:34:47 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:48 +0530
Subject: [PATCH 04/11] dt-bindings: sound: Add MediaTek MT6983 sound card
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
Message-Id: <20261213-aries-audio-v1-4-686258d9d0d8@yahoo.com>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
In-Reply-To: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150884; l=3388;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Gf4AkNsJXHM/L2Gws66iPYJLT1zyoF6jb1XzUoH5SzA=;
 b=/IypeN2TKp7qthOyfZwzA7PHsz3cF1AAMa2dzPh7ROz4Qhv+sSmi5FY0xFWcN8k9RAgdrethd
 FiIA4tzb8dxBQHierADiMvThUm06aoRM/VAXDzAy0hgC0XDNJOABHxA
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
 .../bindings/sound/mediatek,mt6983-sound.yaml      | 108 +++++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt6983-sound.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt6983-sound.yaml
new file mode 100644
index 000000000000..f0451496d1a4
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt6983-sound.yaml
@@ -0,0 +1,108 @@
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
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    sound {
+        compatible = "mediatek,mt6983-sound";
+        model = "OnePlus-Pad";
+        mediatek,platform = <&afe>;
+        audio-routing = "Speakers", "Speaker 34 Speaker",
+                        "Speakers", "Speaker 35 Speaker",
+                        "AIN0", "Internal Mic";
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


