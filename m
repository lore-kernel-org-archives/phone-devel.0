Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180651;
	b=uz3gQ9DBWlbIpS1MO43/R0j/oDYX2794GO+qqRH7y2qTMZlpJ0tH+5cpxVWIMTymCOqB
	 mwSRIJHswi0KN7TR8VTs5Ro5ySRmT1ooCPPn9O41T+h3Lc9Dcf+JBBbLdXwhRndqTOJb6
	 WrRt5y6kiKMR4oYg3ACo+DnkP/AzKJwG4OXPe8oQIhni9JVQfwaYsy9BnsZ5AA/AIG77I
	 Z3+WyfAco8uu05jx4NqtP4q1Qg8YI9AKtKYIBHdYbmmu325hqDJc6tnOtM/TaRnAbFEXY
	 Lvw0K9YA7rMG7yQlNsUM13MnLGzMuBSeUHqtOKeTiA087SIKY2vY0xXguMGeRMDrlEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180651;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wOD/nEoYTj3A5zYSwT78pj36BNCDCqS/6PjzeBqMCB4=;
	b=UC1d9dSwxj/i1SjgaKRNlScagrfmegknnIbNSm/NECZ/S1ivzPYDlFSFtDIic3xhaYNV
	 Zn6V+MRuOehdNlt5H9UeOQ15FCk11PdwU0O8UU7vlP778Os4Z9e+tH8bRLtUDDxEenf7A
	 aGZj4DXFUubMn43MkhPUngFsn7uxwfYTXxap3o/ldld/RwagtYFRzLo1xRrnE5Yb5fRtv
	 Qn6mHpP8k7a08pJPH3OPQHGuqN9yRgqLSC6/s2mSCy7qmzk0YwUxOwDc1KuLTtr+sqGyN
	 MVAWjf8ECM5kC/IjlFq1f6wKupkVZaC72kg8+Oof7huDCa+qCeoOMNrf90nAcx2s5PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofeT9nNg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41D0606A695;
	Sun, 13 Dec 2026 16:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofeT9nNg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180651;
	b=GUVYAu95VJZZ+VWv+3M0dtiGApw7VM3AQf00weAlPm5noiIrFCns9Aa10Dv+WeFMwJyY
	 8ESuQkRwW5MQzGM0OpdbQjvHvzVfxTpubJxGdct4zEwIopfFCfjBVs/YVAMQ3rnFUP4zW
	 0xFeTYdplfJwaY9F5R0w5v1CgMyRhQn/9T1bhv+WfYyb95OusrxdPWzTnshf4MxH+gOt1
	 ZMwnfh93zXjI7szCxtFOHl9cjIcGgLeFNgwgXf9w5LpdQWiSuNbdP/Ze99g0iGUfbVLfz
	 loQA7m05kqY2a4q+1q1t2lzZOqz65X9KpB/YKLrwOE5rEHS0gqIa8kYqZlMsnCZbcbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180651;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wOD/nEoYTj3A5zYSwT78pj36BNCDCqS/6PjzeBqMCB4=;
	b=KKvJB38ep8BnqI8nXHZvfCtmPObQl9fpZY8VN8iByd8wmW4nmFd5oAUshedRGO8VXkhF
	 r3IzctA97uFdMW7aDEFOPE6QHKzZfDEcb5kDEU80KGcMmtr3SxDMxp7NHI6f8C003iDVN
	 lSgA3NFHIJBosFqrNBrdajczIodbNDNNbjswdJBn2263pPTabB4K4KZi5Wc8TbrZYuk4a
	 WfT3guE7r+MAfKSU7IPLYFKK1xQ9JGfNqEGDMuoaK28UTY46/KWTo/tvA05jMJeN6U+4m
	 tXXJcZXfy2cBuoGYHqXPNciisIjhkNcZCMnpgaRYYBXHs7pPt6MjDUbJHsQ92fekypw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D3A51F01572;
	Sun, 13 Dec 2026 16:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180651;
	bh=wOD/nEoYTj3A5zYSwT78pj36BNCDCqS/6PjzeBqMCB4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ofeT9nNgoiZ8UK5y35/B5fnN5lF5qWRxQy+hVFwVLIxPJRMyPaK9NB5PaMIA5o0SY
	 eDybYSCgkYNSxcSMoX66Jz4E5hm97zrjEBg3DtUD+3xnmYGg+J7Sen2rmbeIbPjKtX
	 iXME+cSkV29plo79n9ODBxuEkyBpVKjRPrWXxH/aqEDVfBkMdPZFq6YzrIVl+IvVCA
	 YZIAQkd64Wbevz5oj8ca0oSH62Uwsmfeqxew8Z9P6zAFblzbnqYoxDuc+O7TgwMfJs
	 WSsY8AKi6twvf4PNfjf/Hzz8eGil2Dwq3/W3/m36d0mDPn2lklkf0DKOwAdmvcyq4X
	 ce5vQQiEYUI4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14F9E535C1;
	Sun, 13 Dec 2026 16:50:49 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:50 +0530
Subject: [PATCH v2 4/5] phy: mediatek: xsphy: Force the session on ports
 without VBUS and ID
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
Message-Id: <20261213-aries-usb-v2-4-0ed499698d2f@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180646; l=5759;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=KOe8VWqbano9afR0m3JoGwebvil5/wyBqMRud5CZiis=;
 b=3aU7lMFhjjkeSagRKxlDyJWfmMesfLXvisd+aB/WKTdxYzT4mho9lDLkqDY+IGgwBAbb5w7rC
 tP33xlYwhu4C9UwcXmnIfqY9wYjMopgrfyUM13hCL1PzRy+jG3fKfhQ
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

When the VBUS and ID inputs of a USB2 port aren't wired, the controller
never sees a session: the device MAC waits for VBUS, and the OTG logic
for an ID change.

For ports with mediatek,force-vbus, force all session signals of the
port from the PHY mode: a valid session in host and device modes, and
an ended one in OTG mode, which the device MAC sees as VBUS going away.
Apply them again on power on instead of the default VBUS and session
values, so that they follow the mode rather than the power state.
Until the controller gives the port a role, it starts in OTG mode, with
no session.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/phy/mediatek/phy-mtk-xsphy.c | 102 ++++++++++++++++++++++++-----------
 1 file changed, 72 insertions(+), 30 deletions(-)

diff --git a/drivers/phy/mediatek/phy-mtk-xsphy.c b/drivers/phy/mediatek/phy-mtk-xsphy.c
index 4c2db497a8f8..09d5c8df2072 100644
--- a/drivers/phy/mediatek/phy-mtk-xsphy.c
+++ b/drivers/phy/mediatek/phy-mtk-xsphy.c
@@ -71,11 +71,24 @@
 #define P2D_FORCE_TERMSEL	BIT(17)
 
 #define XSP_U2PHYDTM1		((SSUSB_SIFSLV_U2PHY_COM) + 0x06C)
+#define P2D_FORCE_VBUSVALID	BIT(13)
+#define P2D_FORCE_SESSEND	BIT(12)
+#define P2D_FORCE_BVALID	BIT(11)
+#define P2D_FORCE_AVALID	BIT(10)
 #define P2D_FORCE_IDDIG		BIT(9)
+#define P2D_FORCE_IDPULLUP	BIT(8)
 #define P2D_RG_VBUSVALID	BIT(5)
 #define P2D_RG_SESSEND		BIT(4)
+#define P2D_RG_BVALID		BIT(3)
 #define P2D_RG_AVALID		BIT(2)
 #define P2D_RG_IDDIG		BIT(1)
+#define P2D_RG_IDPULLUP		BIT(0)
+#define P2D_FORCE_SESSION	(P2D_FORCE_VBUSVALID | P2D_FORCE_SESSEND | \
+				 P2D_FORCE_BVALID | P2D_FORCE_AVALID | \
+				 P2D_FORCE_IDPULLUP)
+#define P2D_RG_SESSION		(P2D_RG_VBUSVALID | P2D_RG_SESSEND | \
+				 P2D_RG_BVALID | P2D_RG_AVALID | \
+				 P2D_RG_IDPULLUP)
 
 #define SSPXTP_PHYA_GLB_00		((SSPXTP_SIFSLV_PHYA_GLB) + 0x00)
 #define RG_XTP_GLB_BIAS_INTR_CTRL		GENMASK(21, 16)
@@ -116,6 +129,9 @@ struct xsphy_instance {
 	int eye_src;
 	int eye_vrt;
 	int eye_term;
+	/* VBUS and ID aren't wired to the port */
+	bool force_vbus;
+	enum phy_mode mode;
 };
 
 struct mtk_xsphy {
@@ -201,36 +217,6 @@ static void u2_phy_instance_init(struct mtk_xsphy *xsphy,
 	mtk_phy_set_bits(pbase + XSP_USBPHYACR0, P2A0_RG_INTR_EN);
 }
 
-static void u2_phy_instance_power_on(struct mtk_xsphy *xsphy,
-				     struct xsphy_instance *inst)
-{
-	void __iomem *pbase = inst->port_base;
-	u32 index = inst->index;
-
-	mtk_phy_set_bits(pbase + XSP_USBPHYACR6, P2A6_RG_OTG_VBUSCMP_EN);
-
-	mtk_phy_update_bits(pbase + XSP_U2PHYDTM1,
-			    P2D_RG_VBUSVALID | P2D_RG_AVALID | P2D_RG_SESSEND,
-			    P2D_RG_VBUSVALID | P2D_RG_AVALID);
-
-	dev_dbg(xsphy->dev, "%s(%d)\n", __func__, index);
-}
-
-static void u2_phy_instance_power_off(struct mtk_xsphy *xsphy,
-				      struct xsphy_instance *inst)
-{
-	void __iomem *pbase = inst->port_base;
-	u32 index = inst->index;
-
-	mtk_phy_clear_bits(pbase + XSP_USBPHYACR6, P2A6_RG_OTG_VBUSCMP_EN);
-
-	mtk_phy_update_bits(pbase + XSP_U2PHYDTM1,
-			    P2D_RG_VBUSVALID | P2D_RG_AVALID | P2D_RG_SESSEND,
-			    P2D_RG_SESSEND);
-
-	dev_dbg(xsphy->dev, "%s(%d)\n", __func__, index);
-}
-
 static void u2_phy_instance_set_mode(struct mtk_xsphy *xsphy,
 				     struct xsphy_instance *inst,
 				     enum phy_mode mode)
@@ -252,9 +238,61 @@ static void u2_phy_instance_set_mode(struct mtk_xsphy *xsphy,
 	default:
 		return;
 	}
+	inst->mode = mode;
+
+	/*
+	 * Without VBUS and ID inputs, the mode is the only source of a session:
+	 * report a valid one in host and device modes, and an ended one in OTG
+	 * mode, which the controller sees as VBUS going away.
+	 */
+	if (inst->force_vbus) {
+		tmp &= ~P2D_RG_SESSION;
+		tmp |= P2D_FORCE_SESSION | P2D_RG_IDPULLUP;
+		if (mode == PHY_MODE_USB_OTG)
+			tmp |= P2D_RG_SESSEND;
+		else
+			tmp |= P2D_RG_VBUSVALID | P2D_RG_BVALID | P2D_RG_AVALID;
+	}
 	writel(tmp, inst->port_base + XSP_U2PHYDTM1);
 }
 
+static void u2_phy_instance_power_on(struct mtk_xsphy *xsphy,
+				     struct xsphy_instance *inst)
+{
+	void __iomem *pbase = inst->port_base;
+	u32 index = inst->index;
+
+	mtk_phy_set_bits(pbase + XSP_USBPHYACR6, P2A6_RG_OTG_VBUSCMP_EN);
+
+	/* Forced session signals follow the mode, not the power state */
+	if (inst->force_vbus)
+		u2_phy_instance_set_mode(xsphy, inst, inst->mode);
+	else
+		mtk_phy_update_bits(pbase + XSP_U2PHYDTM1,
+				    P2D_RG_VBUSVALID | P2D_RG_AVALID |
+				    P2D_RG_SESSEND,
+				    P2D_RG_VBUSVALID | P2D_RG_AVALID);
+
+	dev_dbg(xsphy->dev, "%s(%d)\n", __func__, index);
+}
+
+static void u2_phy_instance_power_off(struct mtk_xsphy *xsphy,
+				      struct xsphy_instance *inst)
+{
+	void __iomem *pbase = inst->port_base;
+	u32 index = inst->index;
+
+	mtk_phy_clear_bits(pbase + XSP_USBPHYACR6, P2A6_RG_OTG_VBUSCMP_EN);
+
+	if (!inst->force_vbus)
+		mtk_phy_update_bits(pbase + XSP_U2PHYDTM1,
+				    P2D_RG_VBUSVALID | P2D_RG_AVALID |
+				    P2D_RG_SESSEND,
+				    P2D_RG_SESSEND);
+
+	dev_dbg(xsphy->dev, "%s(%d)\n", __func__, index);
+}
+
 static void phy_parse_property(struct mtk_xsphy *xsphy,
 				struct xsphy_instance *inst)
 {
@@ -270,6 +308,10 @@ static void phy_parse_property(struct mtk_xsphy *xsphy,
 					 &inst->eye_vrt);
 		device_property_read_u32(dev, "mediatek,eye-term",
 					 &inst->eye_term);
+		inst->force_vbus =
+			device_property_read_bool(dev, "mediatek,force-vbus");
+		/* No session until the controller gives the port a role */
+		inst->mode = PHY_MODE_USB_OTG;
 		dev_dbg(dev, "intr:%d, src:%d, vrt:%d, term:%d\n",
 			inst->efuse_intr, inst->eye_src,
 			inst->eye_vrt, inst->eye_term);

-- 
2.56.1


