Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180650;
	b=GedBeKmmvBqs0dfh5+8ZWqjYIUWed9v9HcEpRGT2535X5+8JHRNx0K2g2mUqtJnd8gG+
	 3nyuJ5Z3u/WDTljtCrhgu5FDgx+dRVXIdLCJbbhqSvwtafCDNpuUMDBhasmb4sGmoIjit
	 ynwYgmGFXmBcDgg5rgjGsikgkpj6SHN6396EHsI2LXrnV9mvpe84d432wJ6bFAHAn5gOq
	 RHaqkxNwnIOC/d2NTS0xwnB+VZhObl37exytLmE2zm3PtO4O0Av133chk/+0OFlN7LutE
	 veLjPoWw2k3W5rG1KYCR428Zsi0io1m81YEX6C+Pz1J7Td1sQfoCihqCmbmiCxEiOoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180650;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n1kFBAfgQLsaQrzZ0LmuKCBImQFs7dU+mBUzDAsdYKY=;
	b=wLPeBiqGtdwMN6fpO1HXd8tOTq5PeFv4F00wSENYALu9KsWRTAAM3hqOG1mPUVm7pTbf
	 6ZZf97c+3sazD9g3ns4HOjO4I2FC8sB+vJP9dyaAS3lGKolkEZym18ZZqFRa8jKqAlRe8
	 32sd7+9PAP4xAIMmFamkogVQoW77zBsJIrwHQBr08k9jHq04mubvwTBqlgWbgQqS39hvc
	 nHFedlANFhwYN02ov3f2hvRfYEBkRLGWdbHCdWs6HULvgDcv/r6p2pfIHCoWe7QynnJGk
	 i1cksC/kljKefaWsuMs3hTHKpl18+r/tCyboQsRZ48np1FW53iy/8o+bLInTM/jsbXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEPuz2nu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8724960A3824;
	Sun, 13 Dec 2026 16:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEPuz2nu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180650;
	b=Y2QK9JkYQ1JD6u30O4b/yRnOqewZZT6MaB1HHhlOJ5cmVD0YvY1rluwgV7F/p3E5Uqvg
	 OjQUUuQ+XacCnnnrYe5q8NYv3r4rwJrMuO90C90Uxy/YjM1QvqJ/L/eLoSzpXFdbNQcYM
	 3h1IxaBi7ttYE2HIutsQQILV0HFj+iuwHiuiTYrOLtJ+Cxl60VWJhnVdf7svY30eEcH8t
	 V1NsBY9u7msBfCgHIHDFcc96D4ACUICIMYyKw/SCuJS/5itwn146kZDVuxeqHKRESXmcO
	 0+mMbnW+GM8AK2HY/oexSzOw98O/L1waCDL9YezEgPoWXTXUYtcpTtJ+spTt511hZhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n1kFBAfgQLsaQrzZ0LmuKCBImQFs7dU+mBUzDAsdYKY=;
	b=qq22dbjxslYr0OUeMNcH1IdAs5vb0FthxtSFukEb8FlZEeAg2F/jmWhWMDY65+oeuLEX
	 9m22Hm7KX8ArK1MkUJ1IB2bBRSoSteUR62BIoVFcxDbUukn0OcORH5vTt8kyT46RA1AJ+
	 PrXe+77agsYML/WYAORRaKNgYAoBJFbvNh7ig4pWcwY6LoFuQzkFaemNK/XQ4ecBOOs49
	 4o3gNgZuw8wY0coyYebFREXkYAAwcrnk4kU5CrJTaCcmGv5JOwkqCudBQiW6CWiM5yyib
	 OS4yKLCsCuLqaNbvGV98FC3UmBftWJz7vVklrnJ5ZMAl+EKyrrnG3fsFjmdmZ6BaL3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1F0E91F0156A;
	Sun, 13 Dec 2026 16:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180650;
	bh=n1kFBAfgQLsaQrzZ0LmuKCBImQFs7dU+mBUzDAsdYKY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LEPuz2nu7xPs+X8W6zgalGNeBjhy2KQSLkARp3ZMsDQzL6alFwLQfwhi08+sj1A32
	 t+1s76GSK7Ha4aeIWlW+qZHYKcfQetnWM6rTvk0D690VJCKyF/5q9i4EZFCNreTGTD
	 IftY6QMpJ29ghw8BFW6FEq3asUe71SGRmSWXlAo00Ii6GVNgmf5BJsX3rgKg6NE381
	 w5X4rlxcSMBsd3mhvQ0vaF53oi/lLTMEBqK+fzQPhhlwfLXbI4P68xJ9i6N/SaI1mh
	 vfWaLoclFyWzNELuIWUIW9FgETKOqe+guA9Rh0eX6MZVljZQUZVEu1Ce0GzKyhGJRC
	 eA6pYHm25X2rA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1D38535AC;
	Sun, 13 Dec 2026 16:50:48 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:48 +0530
Subject: [PATCH v2 2/5] dt-bindings: phy: mediatek,xsphy: Add MT6983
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
Message-Id: <20261213-aries-usb-v2-2-0ed499698d2f@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180646; l=822;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=F07pn1WX6C1pQklAcjElvajxdvjdxD1cY9tJdHpc9LU=;
 b=jkGSycyh2+B9SK5qcuPy1ngb/Omq4bBrKd8UDIj8+B0hjBebFzjsvTDJA0PjKfGVd13NPTZG0
 q7U9b61PwxMBKlWwttErv2qFkRnnkB+xKX1cEg9WpGEtHvIlm7DHIRh
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the compatible of the MT6983 (Dimensity 9000) XS-PHY, which uses the
generic mediatek,xsphy fallback.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml b/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
index c00115edf7ab..439015c4e854 100644
--- a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
+++ b/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
@@ -49,6 +49,7 @@ properties:
       - enum:
           - mediatek,mt3611-xsphy
           - mediatek,mt3612-xsphy
+          - mediatek,mt6983-xsphy
           - mediatek,mt7988-xsphy
       - const: mediatek,xsphy
 

-- 
2.56.1


