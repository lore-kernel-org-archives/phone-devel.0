Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150797;
	b=nP19b2OxdfOjbVIy7Fz1mS4fROtCcuEZ09hxexLPjaunXpdn3I+csCMqY+NDuQVBF1wH
	 W3iS+vn04XxqtbP6Y+iEogndVg+Rbst6F4vCiEQIvLeOBgtntaiep1U1UF8HTuU8PE99F
	 mFR93HwA/sTtgll7JR9RUwH0Hu4FGvjecW2jqI2M2V3tnmOs9Fbggq9Vf2uod0w9A+NKV
	 Jaqi5KlUfevq57qwIJkUg+nifdk9Ey+zpgUH8QtBJlOdedgw/zIR1APKy+d/vJWgjPNcq
	 k+sH3icupJ5PGLBAwkvoCg9Ukh92g1ary1VRooUjaI2tzTLLWgRNheIuQCWxlP8jZQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150797;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lScJHsAWPbm4z9sdOrmWxhncDkEJUFqTp0ipqk0oXvM=;
	b=Df5hjc0syRGkpayiP9a6GPmXRPzGY+hS1xq+ZaSg/AWkhv43k8Uy1GdYTLEI+SYxfvUY
	 g8b6KZHOJlnEZvXfzwkPSGkI4dYevdvNCk7q/jTPjMuLH3oRXNG5mPEwGif2nTqTSizsS
	 ClQuIjL/YLzyzsEyjq6bnHzGbs1LqEkgwOsodS4Hk+tVidNfh38aUyT40qtzTQlItAq5p
	 3IrWQumbbiJYm6eK4klWef/pj/QG67spMqehLGhjNIyhNC8G8Eb++7o6YhSELn5Yi7Dkf
	 vx5iQAkXz13tXEksoU1FS1p2OusuXxGb3+fKi4S1HymatipecNluOwFbU0b5CgsAI3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIltdDN2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F6060A5BC7;
	Sun, 13 Dec 2026 08:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIltdDN2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150797;
	b=HDzYL4NTHtD/SgFhETLCYvnlk4TeHBj1VlYr2oITzcBuPfZRNsnZ2jJ0p8aCwrYGJ7jC
	 ggxsEcducPiv8WbyWjjBXOXA/KjTUxniO9CnK9CFd1mAifrcpUXP6W/C/DuMykRyv8Fg+
	 YPsvGvOfprQQAH5wETUY2sY7j0r/WLfLIw1dOY4KupslOPgY+YkHrGopOOPYyTIkcqbbo
	 AxqwPKsbsXhoP+UFXNUjRQYC88GP29Bsd+4rJJuh0t77dotoBpGhC3tBghOquM00Pulmb
	 +RwYIT2YehBTC+gEdC/lGj9k2fVRGr5kt4JaEY2aRebxrkNnhJh5OJs18aqzIWe3Q0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150797;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lScJHsAWPbm4z9sdOrmWxhncDkEJUFqTp0ipqk0oXvM=;
	b=mGHlctZL1dj0wDBYpf9B5aEdLDNDOnB143XfO0q7bOMOJ8ziwqm82iTqiR8Oodk9bg/r
	 uG6Lt/fqu/qsrfIpyfnetJSUdm4NqRHabAQ+vJPF2uVsESUx+627Vd2RFCMIkkRETbwkP
	 S4z03RYLeEASd72+UkgwvBE7QhOGqLyaEoJPewuSLHPcE2pHTEm2cRHb8RzKOn3k4NINP
	 wzkh91501AKnki1LXNCzN7SvsdAh2mLIiJYSI/ZJBGDHVxSzt5UZYhG7Dez3m6Yh2Zjlc
	 4/iNYFPLyzBTnVEmYMQIMCiKfQKln/4+ODscYnqycyYXlxnwq0rOrekS4K9tCz4nCvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8AB0C1F01565;
	Sun, 13 Dec 2026 08:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150797;
	bh=lScJHsAWPbm4z9sdOrmWxhncDkEJUFqTp0ipqk0oXvM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fIltdDN2W0XBaylMjYu4hVWQA8f2wPvOZgMwZXCCJMsbIYBLfl/m0Ath0Lf/Rffwg
	 RlCnksvYsnQCEzRDirnYHWzs6lGOKImLqc5ILXGwM7sywhbgNBePJdcicX8wn0agIb
	 wOHFAX46IyV7am5IOStbCgKBrHyZ4QSf9ruRrcYqEIWDnE93d/c2jKPPEmMpdj7H94
	 mROxwD4HOcDrUwLZGtGw86W3fu84syJNalXg+Zm/dqjdxzgUFPufw+QyHQEFxUhHe1
	 YsemqlVZ42tTAZWooliCXyaBrRTIIGx0o2aib7cbVOGjAnQgRYhU0lb0gpotW1wpPC
	 rt2Y0tmrgEJGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 152E053245;
	Sun, 13 Dec 2026 08:33:16 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:16 +0530
Subject: [PATCH] dt-bindings: mfd: syscon: Add MediaTek MT6983 VLPCFG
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
Message-Id: <20261213-aries-syscon-v1-1-c0fb226016d3@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWuildTlVcSi2sFYlHQQIt5ds
 fySc/4LGAMhQ51cEHAnptlHyDQBOxo/oCAXDSpTWiqZC/POBZ9sZy90ljvZVUVpsIR4WQL2dHy
 5pv3NWzehXd8G3PcDqg0kt3AAAAA=
X-Change-ID: 20261213-aries-syscon-603d1b978ae8
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150795; l=1218;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=YcRd2y06/iZAI4sd2L4KJAmk1IZiE5owHW3+/qIa3X4=;
 b=p04+9kAGc8GQd8s2k/V25lv3LvisCBYlfIPzqVY3ikdnHGiNa7HNOLWPjD6/rja1gLyCaFfP5
 vhK2djdDxoADVSaylvGK73PR/RfXYRWV8o3GYnDTkek3460wpZNHGvq
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The VLPCFG block of the MT6983 (Dimensity 9000) contains, among other
miscellaneous controls of the always-on VLP domain, the bus protection
registers used by the power controller for the VCP domain.

Add its compatible to the list of plain syscons.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..b33205cdc720 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -92,6 +92,7 @@ properties:
               - mediatek,mt2701-pctl-a-syscfg
               - mediatek,mt2712-pctl-a-syscfg
               - mediatek,mt6397-pctl-pmic-syscfg
+              - mediatek,mt6983-vlpcfg
               - mediatek,mt7981-topmisc
               - mediatek,mt7988-topmisc
               - mediatek,mt8135-pctl-a-syscfg

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-syscon-603d1b978ae8

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


