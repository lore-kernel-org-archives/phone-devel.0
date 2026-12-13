Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180650;
	b=xSJ/2rM61EdT3sttvqDsFLFWCW5jqwtAicQT8Ro+fpPinERcLLfgZWqLjexoSZwh/U73
	 +ChiB4kqDONriaQMTOoYRjKx3DexdwEHFP9wq9JQIiAk410H+amfiuso+5Ql+I7HYmq8g
	 YcXrB/mi1yBMJhvm9qF7+Yq6JMre2BPRTZ5M+4YBabCWgF8jwyfUWDxh3zTofKbcZNqTS
	 a0+eRf4WcWfVURt+I89//flrxr9g85C8ZTFo1qfBLItM0tPaa+QS2MVEydCmL/9lJBrOg
	 QQWI5KDvfItVth8694PPVujgMq1YjIemow3cgWTxmzV1SCHHsSReFlgibmbzd1Am0aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180650;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WA3FuiWYL4GKbN9tjd9XM7aGQMgEubDlO1n2v24wm5s=;
	b=3XlJY1ya+mdQoK9iFhW/k64JXkCAYEo4CLPjE3mJpotGR0o1+k5xuICWrwH/pVfYHrGY
	 GOmf8S6Ik4Y1daxR/1Zg3vPozHF/VMlyKem7/aGSemuRg9gMUGQy8xuUVlXFjU1BH940M
	 gDC8mfk0wpZAzzxreonQncBs2Ju5CAkj1n7P14WZ4GDXFbuYqaCFk1bSjV6oryi+kcKLZ
	 DNllco9Sdy6SNF/kJ0RkvC0hLXmI2jT+XHQaaeaUY/K+stCdZcdsPkTbwe/RHWCUQyUxp
	 NsnOQIkvevneYBVacQt8Z6cNH0w98ZLWHszACqGZXhOIvjQ7BWXEwIBxP1uGkI7mroQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSZ64adg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8722A60A3823;
	Sun, 13 Dec 2026 16:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSZ64adg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180650;
	b=2gk8kMFpyjVCnyC17GQ8mY/3KrREkkd5Zlc+kXCLOp7o6I/bcxoGZ8T0zCgEl3Wk6P3u
	 LUVEPzPxcFt7yiygGDgbmhQexmIuDidoBrrYBQYt5L9B+4F4XX1V5Bkfh2XY5S8S7j6Xf
	 Tco6w/O7j1muu51uzg8S4HeG8EslQ/qfZmNdqPGGEGJjfrTqa5+pcrLgpb7XxpXFXPCSS
	 MXHxkGbgi/h5WDUdYMU1z0rExEJL+QZTMa1RY8MpmNhIWPnodahYFPDkWUg202gNu0CaR
	 LjqEYzdHxP9bziMicVRfbpvCcoVJN6tAoqI0jn+33Vo3kAMY/Dk1MAVHhpEXunQfOmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WA3FuiWYL4GKbN9tjd9XM7aGQMgEubDlO1n2v24wm5s=;
	b=0FxTlyrd2UXGUh5iZsSfhg6o7z1C/x9aN81itAXiwq3cwHCahtzuBUcam7+EnrTFmhQv
	 SmWVp98RbL3ECKRopeZaV0x7OS+YBSQD2/4SAZbdTHemw09xprOUIgiucuR0eVfVa7nnI
	 wljGuQE+bRnWGYjWcXOrss9XNHB+Y0Vl751XdLp6y3rfKqI/oKZGapwSwDwrq3JH+zOAl
	 R1UxjstVDnGUIkWkuFrkTHnpWh3zdFJKxbTawa8AGPJEWTgkHgyv8fdUP3M0/7GP0S+x4
	 NVS+DZYmOShY4G039ayhuMZz1NKe0xqTOT8+6TLI2s0etNJ1FZ9H5DLUe1deFJcLB1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F1421F01570;
	Sun, 13 Dec 2026 16:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180650;
	bh=WA3FuiWYL4GKbN9tjd9XM7aGQMgEubDlO1n2v24wm5s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DSZ64adg07UUURWjMaCy509XJw5nuG7HmTo5xMacUMFs9wP8JR993pS3jdlrEloPY
	 F4A+UtzffVMX2JpLPhZ93f4aQYn+cmb1FbJa6eE/IVbVHmohya6MYlbWMJD4bGXiNo
	 xTEa11Q/ouwNszWlgLMNyUJtPeqqQvZ4koj5mKA0PFmjer6pyZibAxgKBfNJX5aKwO
	 tyibnvbixEXwVUyyCi5vRoZ4esj1jjkMBhxDmYZWJScyKFz+SfBV+KRPKvmk5BwKYd
	 NxmQJGXrHKGhS0c8ZhiNlcjZd1mP7blklQsXyesbBPOL1hHpyEDtWDn4oJP2gMP7We
	 mashNP8f/JH2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D4421535BD;
	Sun, 13 Dec 2026 16:50:48 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:49 +0530
Subject: [PATCH v2 3/5] dt-bindings: phy: mediatek,xsphy: Add
 mediatek,force-vbus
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
Message-Id: <20261213-aries-usb-v2-3-0ed499698d2f@yahoo.com>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
In-Reply-To: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180646; l=1516;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Rmd022Xk2HWoaQbgIEwEAvYFv86NnRY1POHmg9Odv9Q=;
 b=acVlwEWzUqjZbpbpQFyGPdHSKqHLperxrfocFQGFcWRJUdLc2pDikMPfDRnw1xCsMgcaPPNQd
 O+iN9FLvOgbAycZa8PI+P+J226IcilQnxLRmSIxmJDJsHX+msQQtYbT
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The VBUS and ID inputs of a USB2 port aren't always wired: on the
OnePlus Pad (MT6983), VBUS is only sensed by the MT6375 PMIC, whose
Type-C port controller reports the attachment through the USB role
switch, and ID isn't connected at all. The session signals of the port
then have to come from the mode the PHY is set to.

Add a property for such ports. Whether the inputs are wired depends on
the board, as the SoC still has VBUSVALID and IDDIG pin functions.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml b/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
index 439015c4e854..d49011a8dc69 100644
--- a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
+++ b/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
@@ -114,6 +114,13 @@ patternProperties:
           eUSB2 repeater PHY connected between this port and the USB connector.
         maxItems: 1
 
+      mediatek,force-vbus:
+        type: boolean
+        description:
+          The VBUS and ID inputs of the U2 port aren't wired, VBUS is sensed
+          by a PMIC or charger instead. The session signals then follow the
+          mode the PHY is set to.
+
       # The following optional vendor properties are only for debug or HQA test
       mediatek,eye-src:
         description:

-- 
2.56.1


