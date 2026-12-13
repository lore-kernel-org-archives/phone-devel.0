Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180649;
	b=SwrUgXr/eXej+WtEJKv0QPWa7ZZq9rR5ANuyqXn08oKlyz8+ekB+Lv6akgMwuCjoiRMb
	 ZqIjiI2K3N5cRwNsPVczm4Z5VGU/QymvZt4GDkFbVrkayvzofqVQjW4AjJXQ2XXWX+gH/
	 6vU2+Hm7dgETvsB5MUrNHB6xcWvA+VpVvm0iTVUIjrFEaJe+b4WNyZon4sEcXphwUHtzA
	 zsLOMO5ZJwzBOcV7jlDv5c838Hm0acuczwc+DYDvIJlT1ewBKX64yzz9SLn8PQ2enSs0+
	 /GEC3LY6kqQGm9ppQqH5dMgrDahHDoSbiCTAMPOz19IaMpP/nJ9HK1prTLW1jX9I3ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180649;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCGhaPV0k5HZrUysb54ixxYc3t+IjQpFuEWOiR/u/bM=;
	b=Zg51ljNMtl84uUWDAxkaMNBKgCCVEGdmkADGpiMtgtGQp0/5I5X0omyKdcxWd7+XPNgs
	 hPgeiMmO4bbdlxb7vgE/+QTnY8HSDgWSobOd2Xknh+zxLFJW5YjfQ+qeAjCoKkuihJ/1Z
	 B3CTZkSP/jrAsxwuUTEmPV5HiyZ7dY9+/9FETz90mhGgfJX06A9Dlk/zGIW3X8Ud0DiBk
	 8msnocCM5RkBylR4eDrzb1KlJdkbcLbfqyW1pxKEVt4BNRMYZAHpZZoNPLaDmJSB3L1F2
	 qUNqbcIv6kvRsy9FnwhbXRJOBGHsHKWWQY8Rki7iAyolopkPL8HeTcIoklMzbZSqS8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRCVMoHD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC73960A3802;
	Sun, 13 Dec 2026 16:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRCVMoHD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180649;
	b=eLmX214rFoYaTm5mQ55hhsy9msleZMh3RqwOUi2UXMC4B5TpmhkeCeQonzZe1caaAA1W
	 S+2LhzSUYTRH+hfyVRv5p3O8W1F4n1rWfunHXW+D4eeyxmCLwlUHEUuwB7Wqs5txc0jA9
	 URc0C17HAQGZ1DM6B6wVhEM63oyeBWq9IBlchh45blO13fmCeqqoyupaDa6saPRZmQDwo
	 TKXmHuO4avFQoHXewP6sueWNZul0rMa9sznX9eo+nT/d/rsheQUGFnzDLaO/vOPvyDu2Q
	 IddW13N8BqTbKUG4VkjENVcvMIx+V+BANmAWAC71Kjnul4skxSyduS5eW02t9xfYbtw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180649;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCGhaPV0k5HZrUysb54ixxYc3t+IjQpFuEWOiR/u/bM=;
	b=wMXGXK10LjHTBTIX9lEJmdWMKAd6Hcmj6h2QuwjStIMRiVsjrGCymYz+4qqQf2BaFZu3
	 DRG0H56y0Bjm+ePFhfk/VRoKoqK730CXIS5J+beuw8AJFXLcUT78jfcMp9qDfw60gYzkK
	 769bQsx8q/gbMU2yP1RxtZj1rdlCqt70Qn8KAFUm1kehUu3uHqlePWkrCQl6X0TtSyuvW
	 JyFrAWoS+J4qZpY6hIIGoOlA2U1c0ebTSr34625OZJ+adBoKOnYDuTr5Uu6Ime7zbQDl8
	 M5a7hUVCGQ/TfMvpl0LPnmywBpORzokbpyJMMDBUsBXhHmSes5ALqhceHpUST9bJyZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E14621F01567;
	Sun, 13 Dec 2026 16:50:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180649;
	bh=cCGhaPV0k5HZrUysb54ixxYc3t+IjQpFuEWOiR/u/bM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YRCVMoHDjNaAIOXmixdGTVUkByWK73aEoQWh6RPZ6+dbW+KnMEHyjo3fom96I+pDR
	 XG55q24k7oAs7zeu2NJgdbKMANV05EBIRCB2NSZ02XLHeyJW/6jIFXYgr+5Tq9dT3I
	 UKT9PORvpE1gAP4Kyf5eZZMuiqXZt6dt15SKarK34q/shPzRxjz4Dd0GPYqDp+eqN6
	 yVYqITyqXW0EJ20+eP5l9S9lbgbLG0h3HTi4EwbYhyPlpkZAEtHOUBlCKDLWv5Uo9c
	 azSFcALa0u+oD6+FBqBj9pYtd120a9ZdHM6XLnFniC4OjbuplW07VH0lNWItLYFWFJ
	 6TYdOa0BIIOHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70CDB535B0;
	Sun, 13 Dec 2026 16:50:48 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:47 +0530
Subject: [PATCH v2 1/5] dt-bindings: usb: mediatek: Add MT6983 xHCI and
 MTU3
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
Message-Id: <20261213-aries-usb-v2-1-0ed499698d2f@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180646; l=1513;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=H6clEg9XG42N1NK3gOqAccC3gh3Z7aVdJ9JyR39g09g=;
 b=vGIKYMvgOqXOEl4Lc0Z8HqrLsy8cvZ3C3Z0IELJEdGmZ10jd7N8hLqxQA9OFeBtuRTIdws6pP
 dV1zW0Ex67/AGk/af2/zx21TP93USohDulssnNkUPmKVAtJGJBriX38
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the compatibles of the MT6983 (Dimensity 9000) USB controller, which
uses the generic MediaTek xHCI and MTU3 fallbacks.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml | 1 +
 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml
index 231e6f35a986..3a534e1603c2 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml
@@ -25,6 +25,7 @@ properties:
       - enum:
           - mediatek,mt2701-xhci
           - mediatek,mt2712-xhci
+          - mediatek,mt6983-xhci
           - mediatek,mt7622-xhci
           - mediatek,mt7623-xhci
           - mediatek,mt7629-xhci
diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
index bfcf13acede0..a2e2f427e228 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
@@ -23,6 +23,7 @@ properties:
       - enum:
           - mediatek,mt2712-mtu3
           - mediatek,mt6595-mtu3
+          - mediatek,mt6983-mtu3
           - mediatek,mt8173-mtu3
           - mediatek,mt8183-mtu3
           - mediatek,mt8186-mtu3

-- 
2.56.1


