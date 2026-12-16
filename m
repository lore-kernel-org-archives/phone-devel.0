Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797454816;
	b=tJHsX03tlTQGoposdeOSrRAzFHpj7iuHGrpt1qbiHcnwuKNWakET5KzXanOdjD+h4558
	 ho+hleYgLdU8kDQWRBvSRfwHJblNWCERpBgHzGIUSBkYafo9Dx8mIy6hmW75KUQtkFI4I
	 DCDPYb5gsBCzBRP8SSGDa9a1JIycn1DGeq99VPK42qP65Sv9Z6C4YkQjXl+F6GZznMZu4
	 g/7hVV4t4T16rVOos+QpErCeYiI+baN39hAeDl7RuWoPHabOWIV3qU9mpcm07pmYJSm+f
	 o84F2DSJfjCMi/T4+Q4svzTB/gtYm52Q5fcFfxJcU6L3P+BCQatiB+W9VnAxV219qhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454816;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ztYQ7m6GobUfG4LxraDpoDSRF0A8VqaXaE5JOkFf98=;
	b=DBV7UOf1fP57Q3vhxqJFD0bzm8R0WFTkIpnxPXXEZUT6pY8lpogwF985MKCrv7fV+SWb
	 79Lzn3dcPFSqGoM3plShxiS+pI5Z1O6jdKzFhqYWEZsoPmoEW0xntBNrPJfh7dFSJ7ZVl
	 /XNFOz5DN6BUkkRlmbaH69rvg3MTF7/aojoba2HtvHPRIBNsgJBU/5EZhlO5pwHSLxl4q
	 xQ3Bvi19AbH9UZV8KTyD+38zf5wPMtFBjcilTbFWUr61cvE4oymxjiWn4Jss2wntDnDJy
	 3LsEFwW3P5ea9tu7s3fUSf7rhxSRiL8yxjskf2uzBXwm9wfcSiQA0P3hoXCQMZydX4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbxHlBEg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CBD606A6A7;
	Wed, 16 Dec 2026 21:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbxHlBEg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797454816;
	b=1b46cjH1RjaYZ3yHqq9Jf8/QJyznzJoHhxm40ADrC57zYr1sP8CGQvAELgFM5rsxTePF
	 HcWc51fYcTonsPo4Ax+r1biFKR52VS3qeLxuz9F0rF4jRzEf9Qm9Djti+IdqjkYCMIiSF
	 t4NTT6p6ZM7PYDKYsz1WmOq6UdSXRtqRnE7L0KTGyDGQJ7vZo0Dji7OjmZRiSXTe34RvV
	 EhQ06a89Y2eX1JZmlANmBbQNFa9JW45RcnkCEJ08P/+F4j6KYhTT45ZIwq7X6ue9VUpRa
	 WW+/2XpNyR3hjgtTIUNzU8zr8e2N6BYYciP8HPla4O6Qi8Ge6aiP5OAGXSfofICDuxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797454816;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ztYQ7m6GobUfG4LxraDpoDSRF0A8VqaXaE5JOkFf98=;
	b=rqgDRauk1ClpG7P/EIljBRL+3BFwsqz59kpxZhHhSdJcG0qQVYZPN/Ef5RqGt01Ethm7
	 eXTHNWFkObGqOlEfR8/qBZcNoZHGVMO9p2NY17bpmXGImW2+ABfnW2CBSSRY0+6cbvmdi
	 kXaeZyHr7TAN/H4sM+x0aVFhIulVzCPM2trnBOAqTsrR+/IKoxgxmXsaSwZmc5yAyRRAC
	 zLQBMI78hmHawdp/XJ1dngiawtOH8V9dJnb46jlKGO6sJ6pvP0KDSClvNa2f24AM3gLVN
	 SJ9g69G2jlCaP9gP7ICOGWXkmkBYGJwWAk5+9xBfHz+XHjAiyH2jcyI1/Hdi6UkynPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8AFE1F0156C;
	Wed, 16 Dec 2026 21:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454816;
	bh=9ztYQ7m6GobUfG4LxraDpoDSRF0A8VqaXaE5JOkFf98=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VbxHlBEgixJa1vWRuIYk168LkoeX7HUzeuR1od177QLvjsKhrsfm17lYJbgO1EJWu
	 F0G6cJg7c8hvx+jSgegBdGF1HdVDQ3tHNOxD86eCgK7HQUq5Wubwghd8pLbkDYkHni
	 leRU1STL9/xsXjxgVNBBujuTIANppNfFuKkBRH/h3CgZmOTlGofWRt4FCyBCChWWKN
	 nwK4so34185FcEocrV4BIWdeUgqSJBYmzgm6MxjM1GqDfjWsGLIhD6iid+9OFVfKN1
	 P/uKiq6tjPpCw7KWNNs161a/Mqd3QF8dkLrw599rKQpfURmnXkIu+Hngrat7Ixn6+c
	 C1+6UzMuyuuSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 672685490D;
	Wed, 16 Dec 2026 21:00:14 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Thu, 17 Dec 2026 02:30:17 +0530
Subject: [PATCH v3 08/16] ASoC: dt-bindings: Add MediaTek MT6983 sound card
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
Message-Id: <20261217-aries-audio-v3-8-d756b6ec56c3@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797454810; l=3400;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=N+yD2bOAQAeALmSTWfrKuia1IdFxsr2uSE8QWMu7GTI=;
 b=TTnDCPdSgxB6PIEi1nOxCNjHtKh1z8PtwLlF0oiQ0ub+AQXp+5QGF7Jcj+Sk4/9L9cIZMYCrW
 lhmTu43tbZLC56WtMFuGsP7AcVdOlRUPFeKKVOOD1+SLBV9KAHw9+xY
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


