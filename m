Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150846;
	b=ku/vzX9xJJssex416uze4nZE+4Bgl1Y2VOV9FQhnz9Vslw8MtlBIPvyLwe43RSRNpEsI
	 eK2rkNp7tV8blD1BnFKbW/VGJY9xZ5anoTrio5RA2UnJL8ecAI+4Xw7xbxiuwJpliw+Rv
	 gz+oO6g1YVf4HbpJZcl8V/9cUMxcnb5hd2ADD0F0Yx/A2UtAdyBjNRaIe502v3QamAfTB
	 UruAQadwDkt+4dbTP2Avfvv5shlPWi7jOf/nNB9JVihUerc1YleaN/PZDbC8qbT1SfNT9
	 DEfNxijTJqK/vepLlUpaRLTgIlrgrIlrzAzM5DIyPrBJPq965aY+Wcs2mCttqAKl+/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150846;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HApQJK9D088gz3RyePcGIkkqk72oOE1QxlvN5iWVA/o=;
	b=NcjcHqIcq3gXjh74s1exmcr7Q79DHk2ruCsHn2dwTMaeunjeFxUhe8NTCEQTSuny1/Qd
	 8e0qCBzJquzfHaXBKBcYZnuq1TDnwW3lgh9VeN7tpjlpULnGaL6XbcEse+lggqvA/h7dj
	 sozGnzNEtrYIZ50CZB+/SaezwWOjm+Be6AhMosq8JPqneMMxthh8wZOveCbwBp4OlsA8t
	 Nn3oDScJrLgv58Nu3iZ5ec/ytS52Dm/x6fKPl67tZIXxPtDyt4M5Y/SuCmx3+MAI9FfKn
	 hG2Yb5hOW2xx6DXfjXDJANmTKBnHGilczToiPSWFUn6wnRz6I0fI6+9o8uced7o1F6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZppuBkHX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC326073154;
	Sun, 13 Dec 2026 08:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZppuBkHX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150846;
	b=ReQetZMVUPvpWdYhpMP4dnRvX2VMK/pWgjcEjNlGlbYBDoiH4zvgKrd+42+j4sl8J+7Y
	 E0ztH1pfK8n/eQTvz08ymvYTQ0zqxfm4iL0e6a2rI2vm7/U1f2dhmZ2SuopFXCnVNinFm
	 25DrgPVDCK22r+uA15Iu2gdMmtQp40h9rieXYib2NME/ejbG5ZrxfRuCJrMdKzreTyBLs
	 pwJD75KTgfKUo4/Igtiy+N/LSlaXPPdKr4hkxAp4jYwCNQ+FWbultrxoDB9Cpecp+uGXl
	 6DDQKnsT5VFDbbmMsA2hR7x3rpIFaVajf3wHqAAEWeto4zZtnDsHGFvNvcLoadQ1X2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HApQJK9D088gz3RyePcGIkkqk72oOE1QxlvN5iWVA/o=;
	b=XViPh/roZD7s5qWdJWM00cyw1bL19P1B3Ivvy4YIqwaZ4fUVXVoc+cdhhX1kLTQvEhh+
	 dDefbJ5JvWNbuGw+FlJxNlk5iwo5lThGGAvWc0ttWOH3Tpj0YmyxwvH9AHsiYy6NYzmNl
	 01/A89wKT/m4ioRpSE6OvHsLJaNvPC4LfPkh/sICHeSb1DshYA6dwyXTZ4Y04OdM7XxSN
	 7yFGrT9yLTKof31J34AUv2BXWSahs+Q2RisdL9JQoaxesMdY9PjE78oOxOTUsfOIFJ54v
	 8qKE8GplVPK9ga8IR3tPKVpMavXeXOPYDLzY5qXF6bpPgEziP5VIDJ+5fX0zVFV3Glg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7A4A61F0156A;
	Sun, 13 Dec 2026 08:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150846;
	bh=HApQJK9D088gz3RyePcGIkkqk72oOE1QxlvN5iWVA/o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZppuBkHXRjGmZRBnFu6gIVZFaZZ1GbwAimX/pWIQ/SKxGGFGta3Syhk6C7Plg1Jv2
	 /qNT3vN3qF4PdB+dHaXqlwM4oMm3RhYuKfwpJvJOLDEmbhe7sPO4nKHvkRjtVUD5LM
	 U4cLaLkD5euNTxHjdEypFR2MA6hlGta54CSjQux/ks/l2NRDwoeQeuMZ8spkNRi+aT
	 CMhTEBMM5S/t0vZklpBSX8GP0VMFKcRJ6rvTq572pG+MgqTfPETDZ0oV/vIGsZJxGE
	 Sx3YbogbgHO3a7FY7/XtrlYiEWTOVUPAqtSs+XXGqmRgcrTDw7CnOpYLPq8bBZ0aYB
	 WgpZJF+UwF+Kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D36AA53317;
	Sun, 13 Dec 2026 08:34:04 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:04 +0530
Subject: [PATCH 2/7] dt-bindings: usb: mediatek,mtu3: Add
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
Message-Id: <20261213-aries-usb-v1-2-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
In-Reply-To: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150842; l=1268;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=QVDjx06RkbByClpGMqUJjV5DPzu++eV5grVL7/YPONQ=;
 b=AO78FopS0++1z6AJGW4cr5SFQYjBbw/2h/4681gw9+67xPjc9O4khPdZDmlM1SMm7aW7q+SyA
 tE3LUTQEjS7Az0/LdvOVCjUGtmk54B3K98ZCj1EOQVhDa5C7+e3/MdJ
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

On some boards VBUS isn't wired to the controller: it is sensed by a
PMIC or a charger instead, and the Type-C port controller reports the
attachment through the USB role switch. The controller then has to be
told that VBUS is valid when it works as a device.

Add a property for such boards.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
index a2e2f427e228..6c0f48329e23 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
@@ -214,6 +214,11 @@ properties:
     description: The mask to disable u3ports, bit0 for u3port0,
       bit1 for u3port1, ... etc
 
+  mediatek,force-vbus:
+    type: boolean
+    description: VBUS is not wired to the controller (it is sensed by a PMIC
+      or charger instead), so force it valid when working as a device.
+
   mediatek,u2p-dis-msk:
     $ref: /schemas/types.yaml#/definitions/uint32
     description: The mask to disable u2ports, bit0 for u2port0,

-- 
2.56.1


