Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436966;
	b=TojN7DUjqoLJ7WuyxeHbhMaj1CiHHrZl18LUsOmsjOoH1396l9d9MIhKdmEjXwTScfb6
	 yyOF4zTCpcX7KpnbiOkQuO8f0/x20zoffJ2WWeyBYPfyWQAEYo3yVHAume9mEptM5AK8f
	 VPfQCDC11kV4CDDaO8uUQiJyN3ggR5W9s/FBfMykaItERnYsFM4jCQJ1YIYxeRhtWTbeg
	 e1uQBgtchRpIOQXd7UMnMERn9uyGzrApmIICvDgwiIGATMI0/NpxJLowEILinx8s2t0qD
	 H46GNL3EATp7wyE+4lRGgCpU+JDnmLqhapopHc6WmT94UIzmkMR8xpmPyPrd/w+xj3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436966;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZfQ9lzHIjkbrCmaVfOZ9Sfeww2uA9W4QtGtdfFJ4HEg=;
	b=4UdK1D0OedJCdYrELQhfnz9iMk+njYdaSDi56jNJaSpmxvZHZSNZ/Q0lWc5hL7ybLvsu
	 oRCUIdEhvqM2appmABXdYrNZUqW5I7C7YJz62JAMeKJvtrr1gMnoqZE5MOtsuCsHZnuOW
	 So3+R47BQMb737Br5XSY/zAGo1i5mRzOz0ya1RUwjY04A3HxTK/sx4kGfaDikuAYnlopa
	 J3As4o7cDoxudVkW49hLYtyagE4xnj0NNpaut3gtccwLnmIT3frncvrgfrm1L7ajOl8IM
	 rNgSJ+lLv36PUaY9tlvLBVzhyH3kOPQVU2XOOMXerbR6La/LuGsMdNU8yqRyMjuUkZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbwKOyCB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBFD606A695;
	Wed, 16 Dec 2026 16:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbwKOyCB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436966;
	b=nwTOSEIXMRlIHH8aDkZwtApgzY7XsJkfO7kKXA1XFAYJKIOVSyL8+Hvu7MM713us90OT
	 eRVIhi85dmBjrvkXsx/+A4jTAjWYzuCOKkOsAXNfCQSmTBHVOqpQGsoThXz7iYQO1s2Fn
	 i6qtDFjOotcfgaSUR4PpCOU1bblg/PP8lsrP9Go4TLlirmuA/oG3OMPbz3zfUoCfCoLu6
	 5dX7IZPjhzUfRiGtEKTMByianZ/K8tSdhlDyVqjLBId6/c8HQPpLMKmv8mw8TrOT9ElK2
	 bjzwMvuxgfSIlLacDhmv/CiG92ZcsFSC1EzUx3oIezVgFVTitVsmqjxGSYDIi/yuINQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436966;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZfQ9lzHIjkbrCmaVfOZ9Sfeww2uA9W4QtGtdfFJ4HEg=;
	b=z7SrZGd5fDzbsJ18Zc6sckcm53RT2VuABaA0yuaMwdlNG2XZ2B3CkJbz44kGaN/5S923
	 og0VWi3TpPirR9rWU7oX8anx8x3lQtROw+YJIHhYIyl10HxE4cTejAlExzoN7P7fLOMVg
	 XEzBdIEdrrsg2l4QhFX4GpGmyX4UNYc7cWa7URli6lFFR0RFpdH0b8lIEn2Tyj2Vki1D2
	 L/QCA5daT22nbvyZzWsYgMPfpAwnfLnjA60ZDx7oicBZWjZqAtqxBplYo1YZ62q4AbRj3
	 SF1PWpmVbOiGrOwg7uVKryCoX8W1DHfLAMSeF3fjVoxax6inPTi80PXqPdXiAx8gzGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 517891F01562;
	Wed, 16 Dec 2026 16:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436966;
	bh=ZfQ9lzHIjkbrCmaVfOZ9Sfeww2uA9W4QtGtdfFJ4HEg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GbwKOyCBCCN8dmAfPcmZ77hAt2let+vcm6UEAa/7IziNUW4aw92bb9yn6kkq1DWdX
	 uWNSnfXuCv876VwAmBt1pvlWbpNXaGjcJxLSG/EQnpgZU6RQCZS5VPJbE8VePVKmAJ
	 WT4XqmM3taQV5raLAD+CTtAHFhDgEvbWwYJNDgPTLKRAG6mEOyYbDa8bL9apwPhtPI
	 VTC+PmC+GIMiHu0jT9SvLoGYfC1zNgAmZUR0+BtkzCO57UXB2agrMfsixyyng8oEBy
	 Zjx8O6zO+mz5bh6sKtU2a685fz3LrA+wKsbbg0k9Wf6DMaU+8gx6VJx5eThtMleYTP
	 UTw7OYefYHJWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8846D547D5;
	Wed, 16 Dec 2026 16:02:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 21:32:45 +0530
Subject: [PATCH v2 05/14] ASoC: dt-bindings: nxp,tfa9865: Add TFA9873 and
 TFA9874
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
Message-Id: <20261216-aries-audio-v2-5-1bfa21fab238@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=2283;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=lT/IVhaewGMXQiIrUMINg7eZO/6v0/hnX666oPiuIzU=;
 b=THoQuiG6zh3w0l6Co1/50490nWtp+PSR8RSQ5n0qOKLlydeiLlSYvc1aUOY7okmOWmz96LT3E
 qbdvYH+RnO4BJ9I5qR0VFSqWKT155cm3+HckkDFrejHBpgljZJYW3vP
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The TFA9873 and TFA9874 are mono class-D speaker amplifiers of the same
family as the TFA9865, with the same control interface and supplies.

Unlike the TFA9865 ones, their board settings come from an NXP container
file, which firmware-name can name.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../devicetree/bindings/sound/nxp,tfa9865.yaml     | 29 ++++++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/nxp,tfa9865.yaml b/Documentation/devicetree/bindings/sound/nxp,tfa9865.yaml
index ff8fd35d9d10..6a7ccf7cb44d 100644
--- a/Documentation/devicetree/bindings/sound/nxp,tfa9865.yaml
+++ b/Documentation/devicetree/bindings/sound/nxp,tfa9865.yaml
@@ -4,22 +4,35 @@
 $id: http://devicetree.org/schemas/sound/nxp,tfa9865.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: NXP/Goodix TFA9865 Audio Amplifier
+title: NXP/Goodix TFA9865, TFA9873 and TFA9874 Audio Amplifiers
 
 maintainers:
   - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
 
 description:
-  The TFA9865 is a mono class-D speaker amplifier with an integrated boost
-  converter and voltage/current sensing. It is controlled over I2C and
-  receives audio over I2S/TDM.
+  The TFA9865, TFA9873 and TFA9874 are mono class-D speaker amplifiers with
+  an integrated boost converter and voltage/current sensing, and no on-chip
+  DSP. They are controlled over I2C and receive audio over I2S/TDM. The
+  board specific settings of the TFA9873 and TFA9874 come from an NXP
+  container file.
 
 allOf:
   - $ref: dai-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: nxp,tfa9865
+    then:
+      properties:
+        firmware-name: false
 
 properties:
   compatible:
-    const: nxp,tfa9865
+    enum:
+      - nxp,tfa9865
+      - nxp,tfa9873
+      - nxp,tfa9874
 
   reg:
     maxItems: 1
@@ -33,6 +46,12 @@ properties:
   vddd-supply:
     description: Digital supply (1.8 V)
 
+  firmware-name:
+    maxItems: 1
+    description:
+      Name of the NXP container file holding the board settings, if not
+      tfa98xx.cnt.
+
   '#sound-dai-cells':
     const: 0
 

-- 
2.56.1


