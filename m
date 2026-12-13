Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150846;
	b=GpQQiO1MatPcTb70gW2VuujSvB6+uA3sgIJuJZ9d1WpcnGeI6YXY/fsJB3ImjoC7dRyJ
	 rrKdKDrxmGal+mqs7dp3PNLpDekaIZA/P4I3WqgiUZ71FRtMsTpaVajf7OUM6k5j5Pj0o
	 mWYMRmZS2n64foXGd6I5qtPcon0U221tWKQZgYpr8ZaMVQ/XO53+WGU1iUfm1m5Iwz9W0
	 l98d6VCkr+30O2Bcb0ijj3Aw8Bkf5VRHdy51+X8kLGLyV0lvCh3ejMO1ENQ77HEDW9qaz
	 dhJ/0F7ahbkJQEDbwNeVNcjmBPPijy9rQs6iVpI5HIXk7pIR53gRfP2I8V4VY18BDng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150846;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bp4jz/NjCGsROM5OpFPqwG6ZSiCnVQfBvDl5vgW6tw4=;
	b=Sd+kkbwSag8npCfuUv3UO5RFZBrEPb6QE7MA4nE23p6V0uLZrqqNGRVrviLdM1tGAccE
	 73cwws31dObGguLSU0/KJZZbgRT348ip5uGPD1DgHRUIveWOr6aMyhGTgQZTKyCHlOm7A
	 JFhKy0ZVgBQ9PaHG9ptFIn3BUAU3ppRk+W3Y3ZQLM0PkCG7rEDh1N28nGnoR+e9PevDO0
	 +1lMTXI4tNqQiIDaTOS8hveeotJgS71xKDivIYgAkRoXqL86Hi7Z4T+0u6OWkd5KjSuhm
	 18KdXnTLH+hEGyfebrZmfVllWdxcjORBGUCug4sFIGihHqkhE8YhvXFyYmdgouk2nVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsfDI8ai;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF256073169;
	Sun, 13 Dec 2026 08:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsfDI8ai
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150846;
	b=W6c/9rqZDqN7SdX/8kxqGGaCJCNZ6nKXT7nNVmteF9UBc6MBzsowm1P+fVu7qr5/VGG2
	 mlf5JOQSPJ9aVYUgflWFjCCRGJu7ZbaJ7eEAZrVZXxrxAa4vbslyBSasRdMMg+suIU75b
	 d/gCKi4Ip+YXKsemwuxdk8rM/NAzW3myn6L+Re4zPand1c4DwyH5svqDUY2PtE5ItbM4y
	 5gtqYrgvHjhLVYzqLsPMp+5PH9y/79aYNhl+8p08o9TxDdq9J/uy56oNGVZOo2Rs191dJ
	 gxIXemX8GCvPHsdB8UFy1PUqqYe9kLfixDun4F7fS2TAyaaZbBwXUA6AbzAyxZ4OvHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bp4jz/NjCGsROM5OpFPqwG6ZSiCnVQfBvDl5vgW6tw4=;
	b=ugA14s5bmiSkX3aBeVeZB8O0BBSKLhyVWlkEVm0R6A3Qsgo16NjBT69knpD7mncrXudI
	 Qd+lDeyD6SGS1QBgznABC5joRuV+kDndlvdYOQ+jcR6hrIL6pAnYFQI+PmFvvLVwG37a2
	 D2XZkeVpe8PmtCYURoBi8CqLoADt0wE3+IRQogk9wGLEB4FVV7qMMkSLEczWyB2E5FI41
	 UuvTfqxqyymr6IWxTZVh31WXG6bXJT5j1+ubqveIu60p+WsPMUuphEL6UHPbPkV/17jF5
	 k8vsBC5KYdq+6Jla3f/yxPzW8WOYzMnovHATDf70F+cGn11xmY1G1XBWmYaKveAA/YA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE8C91F01570;
	Sun, 13 Dec 2026 08:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150846;
	bh=bp4jz/NjCGsROM5OpFPqwG6ZSiCnVQfBvDl5vgW6tw4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dsfDI8aiUmhX80Cz7Q7I0zAqu8wsMb3YBd+r9O3KJA5/p7K+b89J+p2H+Q8fMyN0g
	 MvxhZk96vXYkBGS4BN9bDNMKlkp6j24TjC7+T/ByScuh+6Dv2fzSKlNaRe4k6BOpzk
	 40JSZdHEC2TkH4wMkF0oEqoZQBWPxmH5r3VVZJ9pnqg5S4Csx8v4TCpo86x/simC7x
	 momepj9MWVeeQzia1Xn1ZhB8BEqdnU+qKuVnjPtXZhce/qFp8yJY42YZqba2AgldXe
	 jkuJiFTX+WbPbUanPvcYFt27WmB2b3aQ2nZuG4tpinRyTc03BFDR0gIQ351eWwLAA1
	 7NVW9CujS+0ug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3BE0653325;
	Sun, 13 Dec 2026 08:34:05 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:06 +0530
Subject: [PATCH 4/7] phy: mediatek: xsphy: Add a BC1.2 detection submode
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
Message-Id: <20261213-aries-usb-v1-4-6760cea7bdb0@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150842; l=2008;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=1k6T5tMa1cwajjskyu2DsbjpTNKbHWQHy0UzDIvbNfs=;
 b=wO/jQW/YG0enurfKkWyC1yFphVotFTZyZOXElvYURqnT9gExl1yHxzfm/LUdvVrlVH0s25CMc
 uLoTT5AuhYRCCdos+Q7n/CAT9nee0Ak2amyNIi7Fn965zUWkEzWGqvo
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

USB charger detection (BC1.2) is done by a detector outside the PHY on
some boards, e.g. in the Type-C port controller of the MediaTek MT6375,
and the USB2 PHY has to hand its D+ and D- lines over to it during the
detection.

Add a PHY_USB_DEVICE_BC12 submode of PHY_MODE_USB_DEVICE for that, and
implement it in the XS-PHY by enabling the BC1.1 switch of the USB2
port, which any other mode setting disables again.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/phy/mediatek/phy-mtk-xsphy.c | 10 ++++++++++
 include/linux/phy/phy.h              |  3 +++
 2 files changed, 13 insertions(+)

diff --git a/drivers/phy/mediatek/phy-mtk-xsphy.c b/drivers/phy/mediatek/phy-mtk-xsphy.c
index 4c2db497a8f8..091d25c89d0d 100644
--- a/drivers/phy/mediatek/phy-mtk-xsphy.c
+++ b/drivers/phy/mediatek/phy-mtk-xsphy.c
@@ -471,6 +471,15 @@ static int mtk_phy_set_mode(struct phy *phy, enum phy_mode mode, int submode)
 	struct mtk_xsphy *xsphy = dev_get_drvdata(phy->dev.parent);
 	int ret;
 
+	if (mode == PHY_MODE_USB_DEVICE && submode == PHY_USB_DEVICE_BC12) {
+		if (inst->type != PHY_TYPE_USB2)
+			return -EINVAL;
+
+		mtk_phy_set_bits(inst->port_base + XSP_USBPHYACR6,
+				 P2A6_RG_BC11_SW_EN);
+		return 0;
+	}
+
 	if (inst->type != PHY_TYPE_USB2)
 		return 0;
 
@@ -478,6 +487,7 @@ static int mtk_phy_set_mode(struct phy *phy, enum phy_mode mode, int submode)
 	if (ret)
 		return ret;
 
+	mtk_phy_clear_bits(inst->port_base + XSP_USBPHYACR6, P2A6_RG_BC11_SW_EN);
 	u2_phy_instance_set_mode(xsphy, inst, mode);
 
 	return 0;
diff --git a/include/linux/phy/phy.h b/include/linux/phy/phy.h
index 8de60875a481..1c576c4e761d 100644
--- a/include/linux/phy/phy.h
+++ b/include/linux/phy/phy.h
@@ -51,6 +51,9 @@ enum phy_mode {
 	PHY_MODE_TBT,
 };
 
+/* Submode of PHY_MODE_USB_DEVICE that routes D+/D- to the BC1.2 detector. */
+#define PHY_USB_DEVICE_BC12	1
+
 enum phy_media {
 	PHY_MEDIA_DEFAULT,
 	PHY_MEDIA_SR,

-- 
2.56.1


