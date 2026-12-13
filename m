Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150846;
	b=wdQIV5suUo3kBQahTFPVI4leQE1D6FDCBCdNiN06VNf1ffkCENuly41Io/LJBYzcRxWh
	 sZmLNgQX9x/TlYXTg36nOVk7zK8dd6bsD1V4flDx6yzNDQCie0mB2NtAysLLXrxAMS80k
	 KJ8pT0Lr+OlbBsMJ+lGLwzyKVy9JIG8JjBXJPcJTLjFdGGN5NuEqpXeXdYx42ovduLkYu
	 yzlJ8/HsydeJP1bwgzmAm6VUvB0z0YbKsJD4DbqdE+TUyClUVFKmSSqVyfUIsqP5OLWnF
	 Peqb8v5cYEENPOzxDyuc4m8J9u5CwftgeoPdP/Ep/flL6em4uuJiVI5Vyj+t6cks7CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150846;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n1kFBAfgQLsaQrzZ0LmuKCBImQFs7dU+mBUzDAsdYKY=;
	b=1DJgEroyk0x1+W7cfyhYUTvTmOOiSzaa4DjXLLN8zthIpUbGHCB2JFMH4/JgXRPsGSAq
	 lXecj2dpQFyZ6xpD93ByIHmONitCrBJQFGD/fJjykXkhi/b8cdSda9b2lcNiRj5rR+4P8
	 n3ws8ip5wY03aNFLLxVWH0fiZDSSSbg0P79ryNa6tsILVneugPj4a7UZUwAmR7ZlXw3M5
	 dRYhNrZD3MGJPmkglZjOqWMgriR6nPDIuTaStzvTMc/6bsBZns1Pficc/XswwcVJp4TYJ
	 NNFan+nfgHVSquecSFvfj540fwFJMIhTmONPOIO7YfNsKluc7OqNdCHdY4Mf7+JDldQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J01hDKBz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA3A6073167;
	Sun, 13 Dec 2026 08:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J01hDKBz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150846;
	b=FQ2W+MWQxdB9jDuqFFO7WlMOl7KMNoQOZr3HO/4hwo2vVudecdbgGCXV+oqf6vB6Ytsp
	 jjmJwcvePT3V4r5PasGmn0py+I0Z/hu/x8JJXNR2CSyjvrAgZW0nSnaTPWL59wCa6eE0X
	 IS9ND4wLQGk/c+OOidR83AFCGZPcD4zthtF5DvRBlymhdv7JyHttPaKBgKMoH3ChtFC7Q
	 B45fPzP+888EZzPcr+nec+pautHlE7Rp7WEQhLiqBMsC/l416OX4A8PfvVYTR2nhVWhkA
	 vYeWGgKfeP6DM2fvtQtYmrgtMiXePsXwEXeyPI+cuvlpX/wXgPq2QaFtaxAYQyp4Yww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n1kFBAfgQLsaQrzZ0LmuKCBImQFs7dU+mBUzDAsdYKY=;
	b=w7eqbhsx/SAsoBZsfpcpcYUDAyRKdRx4EWGpPFTF9X8f0jnyy/9Dld/cp/TyQXcZj90L
	 NrcdFLRqROflfEKzLQG1nXYthWmUuF812vlNiDTmL5bZmSLV4mgGoxhVjhu4mQM1XipuN
	 cOxUPLJajn+kX/UmrgxpCXJ2xv2B8Cdwe0AsrNOH8Zrfzfg5r4vYEKtuL9++baHSNOJk+
	 CI5+Icb+qIV5KvOj+yKy/g/EzBWhqci3XS/G76SdOpDHkewn94N1vQ/xhvM3mo+WgpHp7
	 xelGA/4p+QXLwYGPYsMJ5d3brgjlYkjaGHz/a+wRESbps4WxxxLxZF2/9g8M2hXsBKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 821D41F0156D;
	Sun, 13 Dec 2026 08:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150846;
	bh=n1kFBAfgQLsaQrzZ0LmuKCBImQFs7dU+mBUzDAsdYKY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J01hDKBzlhSJ0/HTX/7r+IWNM9AyDV4Vrt3Hs+Lm5IPZ7xwzCA2P1bnmrewMLTqN0
	 H5Hx9m3Ky4xg7nPVgQjflb/ZxKqHPpNpAP1676oEC6UMi3Ib25GrCyel8q4YIIOuly
	 x94mzJuX+rGZTMSg+ndrWb22Nxumn1K/oNbJi421W7T+YPN5s1mzvfZbUf4SC1bBPE
	 srsbN+MU8SAgL94PrPCdqCXheNRM18X+p+IGjbCHuVw2bkpu0oiUCmc1yzQi8vC8u2
	 lNa7EqpO5Ml2HRALEl0/V0VuuW55xLh2JjZwljBaTM5ZI0bnKjrwd6XpSs9ZWUVRbp
	 mED9hRJtpzGaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0DE5D53321;
	Sun, 13 Dec 2026 08:34:05 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:05 +0530
Subject: [PATCH 3/7] dt-bindings: phy: mediatek,xsphy: Add MT6983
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
Message-Id: <20261213-aries-usb-v1-3-6760cea7bdb0@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150842; l=822;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=F07pn1WX6C1pQklAcjElvajxdvjdxD1cY9tJdHpc9LU=;
 b=7arDMqwfySafU6TX7E/ARY6SRE9+VRZK3dEIAETuaN3biwsGqJtgAILLxK4mH5SvvVucIg1N3
 LcOakIeDeY4Bjup7y/IVpA5PI3kblv1pTid8E4XAxu6TIxxlMZUI48N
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


