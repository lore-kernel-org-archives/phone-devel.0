Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150893;
	b=cEh9ZsPWa/ebVRN7LigLfNedPjFcbDDXgPWM1OWo5nD9bJAvtdvdTrEVmI898qcpZ4W2
	 zlhputo3aCdDjlD1pKtSt9JIsCsYo2LXstt7e54If6Yb+CWIQ/vQ6v85AbbqeSuH3Wt6q
	 4fJyiJuPIvzlPNIa9WCuH6y5NjVTNSVYAMMPn/lULWy94cXFfZ//YXMh/7ZMJbhzcO7qv
	 tQGAVf8h6Z7xrxvFKfavGluZunQUMX5Jd2hx26U+vGi1Z+kW4ICGMvwOplj2WL37fxDqB
	 Sfj6mN9o6JZIEl30TKhNgulXZ2Tq9RqCTEdlLGoSFRMbaSggTCPY2okBJK2BYNPlOMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150893;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BH14z1QVT/rw3yyZ8sPOKZWu4qP0ssaDYlcg32u2JJU=;
	b=NKUvBlFk9VeC2E1kcF/IPn8XWjmh7wqeJ8Z/SXl1Yir/5o113EtJY+EE7UYltOWkOXOy
	 v5TMIOHSwqc1JaItBLZNwgNxTiZsP6hNjcIlnUQkGPCpLt5OxwKbnY6Yczyf0pRoxbE16
	 HS3jpGzlQhE9G5fHRmRB4RZSxHiA5wtpJp4F/QEreehg42MrIG791RjJga+jZDRNzSm4w
	 guuy27uhrlKqDxIXCuQH0jSED8HsniOTXBIKfUOuZ82sE53YNkv6CvxUtdUH1We7Bo/k9
	 VCuAHtML52Dt//mnK1y19Z9+axB9twWkSTuE3lXNk548gf+nyoh1q67AMdhwg2rVn6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvuJcBPM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2016079EF7;
	Sun, 13 Dec 2026 08:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvuJcBPM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150893;
	b=JuYzZGB6eztewcdBRRqBi+sEnb/Qpg5AP15aLosdmWP7lzVVDATcnLFucmckM97iZMI8
	 5lPQd+/xwi0Pi/Yv0805mwUAOggizGfGiJnJLa/e08UwcpcFXIfNPK9X7bHRLsxuNMPrM
	 oZifZg6g2jn86SgJUt4CkHA0LO/u4T27pujVCfk2rB3l3+K0HA16wa6S4pjhSjRHCruce
	 jWyrCCZs4CepFhRFs8p8AGYmYdL+wLjki4RHshzmGQpDtOKlpUJcGaYNbE/ruIfMhS2Ya
	 lmqQejgSbliWWnU0sZuILKkNRTM25iXjE+sbk8GzwHh+QJ1Ph7waq7cgLrb35+wNv7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150893;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BH14z1QVT/rw3yyZ8sPOKZWu4qP0ssaDYlcg32u2JJU=;
	b=pZRlFuN63RUWJt3qgkdLhdElduBVxaBgowTT6mV8oEwtWHKSbK/t4l+GmfDl3YYMiR/I
	 wpTa/fxZqwPAUSbZVphncMIaJrrPtSdH6DEzg6WTd/GZmP0g0lzmdOxv8I7D8ym5kw7YV
	 oYFXz/sdnWkXMbDFUsOmK/V+DsW7PpUYcnAgHX7xkLAOhqaJ1XLOdlCjx9ymHPCZACGxF
	 sHObaU1bq5dwZWxCPGIJYFTfX6Qtp0EsbrnvrybfoHKPTeezmVu4esVFOVIUvCw5DK8lZ
	 emsg1jiq3Wt5OzMqjDEPviQBV5qHhLnN3SWUEQivLXCYyqSlrC+2H250DvmcoqyO44Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 44F151F01806;
	Sun, 13 Dec 2026 08:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150893;
	bh=BH14z1QVT/rw3yyZ8sPOKZWu4qP0ssaDYlcg32u2JJU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gvuJcBPMjS8eTTZwZt0N0lodeAq1Gjb4P6YDwaODLgm2YF2fEtVCJg6G9KJuRXwAW
	 BjefphLdYZDQhMVuheFrhpUXJ/CkecBB1hTA9b5Wr7szMYGbOJjwcJu+mviFB+uoiK
	 cLcjnusZJO62SweZgt6QWheIEUGA13t/iLL24mqzEHPpSVYE+XLKkbC7iXUz2oAptA
	 NklYLZeHjIbYfCQ1a6+RllnLkxJTWVMg1+aLpeFjNDtAFjuAJXrbF/GK9fKCRpHjuj
	 did92cHOTlRU9xDk3421lCeZPAhdwluHa3ceF3eZ9sXzhZ8sCR6PeunyP8h+Q4MD1s
	 NwuCpzAM7jOVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C5D2153383;
	Sun, 13 Dec 2026 08:34:46 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:46 +0530
Subject: [PATCH 02/11] dt-bindings: sound: Add MediaTek MT6338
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
Message-Id: <20261213-aries-audio-v1-2-686258d9d0d8@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150884; l=1876;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=WOJHHj1fstFUkJ+ziQqBYsj68nCK747/5kWnS3/B2Kk=;
 b=WiYI9sWHUTkI4nxMsGGTv7pN/4H+YhTjAQ7O/a1/pdgPntGIK4zasVkB2EoLL02PPaLqPJLmX
 q0sKt/8znJtCPpldtBgea8/4jaqRqDLe1fnRjcx9Z5Aka9Jzj37HufZ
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
 .../devicetree/bindings/sound/mediatek,mt6338.yaml | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt6338.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt6338.yaml
new file mode 100644
index 000000000000..ca5e5d922a9a
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt6338.yaml
@@ -0,0 +1,54 @@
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
+        };
+    };

-- 
2.56.1


