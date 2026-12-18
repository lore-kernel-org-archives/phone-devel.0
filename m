Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605514;
	b=0QwCGc7eU/40VNFMpzOm8/8hJFyu/n4wdkJRRQ6lGPiL9iANKRFpHsmgw2LrUMCRvDgZ
	 Sv7QSnYzxAqobXKvhNLSC8OZoPZ+/UkaxjZyms2pkyabkPQy3faiX4i6Zwmx5ouELwoXJ
	 LW24J1KiQecJmEyj9+SMD3Rw8HznuZTim9QL9yd3JXFie2eboGs2KQo2q4m8vcHBQgtkN
	 QyByFiHU7M3k4Yp4/Y4ZALipAgOlwmWjnUuYSMbGxEm8EtBHYO0D6TNUjDSoLrQ07zzeI
	 tN3A4sd8Aa8qRo2PvKC7ujJIsSqVlicCoq0Firpw8HhIM1dZkiMClBPpq4nIF4W2wqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RqMK7Yy+ARjUZyw6/uB0k5cYivLCTt56MtCynPWSgEQ=;
	b=BQXqhPN6u3VN0nXN/o/fpnMviNPHYKbS3A+Uri2UE2vugD9sj89lsKqn/aaBPaqydulZ
	 Pi9J+L6i2wSvaQbN6tfcQrkzWCEGezQxfmBPkFY0myYlEXFjNk599OJuBnf3LSzxNcPJk
	 1dnt9jPjD/80FOT74gi8BPCZYAdMQJi5+dy/WKDDcWLBKdWG42WqWPP+nfkDeKQHAZFDg
	 dPp+pmpLVJ1gRs+aaOpLlOgItaSzryyMSuIQrdxU9y/Sjb/cBbv6wr8wILo664X9VJfJb
	 a98qQo2kpZshV5JKwhNiNnlRHjm5mGuxBxs1s7DioJ2vUbAM4qipKYgjQ8sI/4Pioxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=GQucnjtY;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B599606A339
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 14:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B599606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=GQucnjtY
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56c8410f28so116008666b.0
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 06:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605512; x=1798210312; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RqMK7Yy+ARjUZyw6/uB0k5cYivLCTt56MtCynPWSgEQ=;
        b=GQucnjtYZSACiYwlAMBqssu9nDZ0lZRqMckipExUkSp3Vup3AI3/PszOPQb9Ukulup
         GKAWnFntfRdLA5sUNZLqk6Ag7k0suk2ihxtuOCRXf4fEfu3ICqEv+WAVDErUMSXCJgsk
         ac0oopm4g28tM8HuzzFRVJ8r/KZF0hvL06+CE6a+T8o3aaWbfrB9bapxI0vfgwz4T+m4
         I+pdvQ78XOWBpQA+ceXj1I28ZrCQ4aJi5nPFYOnVxPCeH1ADUquMTawCVFBuAhbbkfYa
         Vz2sQ0riViAdqWWId2prnuQCz7cJhB8mDl/fZgXSTwkVK5fGY8IAjxLn/8Q6O0q8M09A
         YeDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605512; x=1798210312;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RqMK7Yy+ARjUZyw6/uB0k5cYivLCTt56MtCynPWSgEQ=;
        b=qc3338J4QQTNoe4FhNgUjV9Q9t3wr4FClDTGIzyYOi6wzhrxXs7TluAMSLJn4NKb1R
         vF2Onw+0ZfCq84Dbb7rP+6IW3MHpC11liZzcwtX4KJPPR14hapZNNy0PWtZDuEqulU8Y
         7mfJiAyn6zlqsrlONvkFwWKM0CaDPIv2t8f3Hm5f5snyMvY6EZ2zk0e8v8vNV8U9BgqQ
         krLSwkuQri8J/qHfs91k01+jNX64bkIw2PaYix6dbuHEMchVdMVyssiJt0fZtHvfiLFC
         qgR/DehMuj0Le2K+Fh2Kk0AFoUHicqSvCG2C5EDhubvmAWR6NTQ9gTE2PAUJ3nrDz/Ex
         NV/w==
X-Forwarded-Encrypted: i=1; AL+hErE/RL/dAMmHAxjoFcskgsH4irnKVOPbhIuSf9BPoLS7LFoAQBlspGsj6RPF2FQK2GRSPQ9l5KnG22uvfA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzc1pWwBUVUpT5uieZXWop5KA2gbJgMabxj/RPS9ctAXw0DEKv
	uRLbzQJP7FKrgM0I91rx0jV23m2EviH5PTLql9HUIyu8pYqxU12eFoc8eD4LgUdKluw=
X-Gm-Gg: AZFdTZco95Ob/jYUY+Q7wVk7zrVULWSOmBSHRtGMaZjLeUykrrN45w4TkFMo56K9+aY
	bXAs6W3sM+00HfJ9Ew/2eiszYRN5kvVJWcBcBTiaLM4rVqvVpr9l3hG+QCJBDzW7G3BloIyNLlW
	MnKwcSBiCX9on/GIBAExVR2k3tZYSrHbe9Qd+nIg9muoKbDijG2F8XK68dzkHQl5/eck35lYxX0
	D5ZJ18tDEZ2GdZSxzc9r4XaSGsYTPcL4rHtw/LfY3p+D8Y21Lkg0agOepxAxtrPNDqbVk9Q1XT5
	lY0Menx7cYB8G0V6HPxD2xBSfimlkAFPu62pvAtzNKwpZ4Yn5ZHwb3wmsFLybiAEtb8+gCjOEW0
	rhLVp+29+H+vua2gYECuRLYA4sCZYLdLsn6TXbW1obzsi63k9R7akQDIM7PBCK06TKXG3bxw0El
	Cz5GYjsSge1PGTpRFc5y/29Z1pV9iXWw88Dgf5/53HkrMO/4TrehV26QU32WWoS4OkVk6E1i7zF
	xn+NVUIDT4lAzJAd59rvJ7bN+rRTNyqhtfIti25iPMBvHmCFDTowCUSr3bIUcYDh341Q/W1LYi1
	l2vVXUczCVee47NSNYxj3DMgxg4cozpqZTZBPYlsN2ZvU0U2nGyb+VuTx3fE5PDOjj5nv3mzn88
	pbd1r+sAaoLGmfA4FSLeD64QvO00QdsRu5PCNoFDNfzQ5ooPmjA==
X-Received: by 2002:a17:907:d7c9:b0:c56:10ea:6db7 with SMTP id a640c23a62f3a-c599117fdfbmr8365066b.15.1797605512523;
        Fri, 18 Dec 2026 06:51:52 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:52 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:52 +0100
Subject: [PATCH 6/8] drm/msm/dsi_phy_10nm: Define PHY_CMN_CTRL_0 bitfields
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-10nm-phy-fixes-v1-6-d1cf48dbd918@fairphone.com>
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
In-Reply-To: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=3322;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=659NsSKv8d0PZrVVToVzGLCbwgEHMIOpvj3xHCsd/BI=;
 b=bfJRJfPcxvAyLzFHfXJhev75oDh3uc6Y4BXPDI0oOCAToFHPjnKDiQrD8q0CjHxNK0wC95h+x
 gqy1jJKzQR+CVT8Rdr90oOCjOCDlfMOBXhPt4olsOCBe4a9xtzcDXBL
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add bitfields for PHY_CMN_CTRL_0 registers to avoid hard-coding bit
masks and shifts and make the code a bit more readable.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c             | 17 ++++++++++++-----
 drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml | 10 +++++++++-
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index a274a90fa2f6..d82da58bb644 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -304,18 +304,24 @@ static int dsi_pll_10nm_lock_status(struct dsi_pll_10nm *pll)
 
 static void dsi_pll_disable_pll_bias(struct dsi_pll_10nm *pll)
 {
-	u32 data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	u32 data;
+
+	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	data &= ~DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 
 	writel(0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
-	writel(data & ~BIT(5), pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 	ndelay(250);
 }
 
 static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll)
 {
-	u32 data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	u32 data;
+
+	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	data |= DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
+	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 
-	writel(data | BIT(5), pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 	writel(0xc0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
 	ndelay(250);
 }
@@ -843,7 +849,8 @@ static int dsi_10nm_phy_enable(struct msm_dsi_phy *phy,
 	}
 
 	/* de-assert digital and pll power down */
-	data = BIT(6) | BIT(5);
+	data = DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
+	       DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 	writel(data, base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 
 	/* Assert PLL core reset */
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index 079a980dfa27..bd5cd769ab5e 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -21,7 +21,15 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>
 	<reg32 offset="0x00020" name="VREG_CTRL"/>
-	<reg32 offset="0x00024" name="CTRL_0"/>
+	<reg32 offset="0x00024" name="CTRL_0">
+		<bitfield name="DIGTOP_PWRDN_B" pos="6" type="boolean"/>
+		<bitfield name="PLL_SHUTDOWNB" pos="5" type="boolean"/>
+		<bitfield name="DLN3_SHUTDOWNB" pos="4" type="boolean"/>
+		<bitfield name="DLN2_SHUTDOWNB" pos="3" type="boolean"/>
+		<bitfield name="CLK_SHUTDOWNB" pos="2" type="boolean"/>
+		<bitfield name="DLN1_SHUTDOWNB" pos="1" type="boolean"/>
+		<bitfield name="DLN0_SHUTDOWNB" pos="0" type="boolean"/>
+	</reg32>
 	<reg32 offset="0x00028" name="CTRL_1"/>
 	<reg32 offset="0x0002c" name="CTRL_2"/>
 	<reg32 offset="0x00030" name="LANE_CFG0"/>

-- 
2.56.1

