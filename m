Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605512;
	b=xRcE0zzAIzl5YA44NBF0MvPAPOwXMEhTTh7MYlboNNvbNSmwMadmm0L+53dgwQ1F/RWl
	 sHiCCWV2J+c+2jTd+6NWAQHvYEdJuDuGMInr6Mpott00lkLd01GZ27xwSzmXsC5nSJq32
	 6C9sb6mDSAAvxsSVtSBEjfuUVoBOjYXlj1/s8u2i/lE1SklOWww8qQc7HPPFJzfjEnM7a
	 ktxUdTVF2l7MRwnd1tYVuIyDyyKXXGtu1E956/yefcUgARhsPs/7B2VLUzVPMhXEhQf59
	 8pFX+7zK6SQCIZmLizOdW2gPdmIaOcxy4wMMYrvKkbiYDPG8Zi5yGPOBbuESN7S3HPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pe9LJ+8TUzL9s6JzTsU7SF90ep+ZMPD8GzryztrXdNM=;
	b=aioPrvhuwFz93wd0qKmXsdkzNTqCenGdf8wKdvbFn6++ZNYkqQlS+P+GgCMfmDpC8wy4
	 qHlbJxN/6K+HJSTtZIK+Dkc1Ajtvr6bOkrtdIbdSzYzqdHK2CaTrBnvzKQbFMu1CrWwxB
	 7vzKMaJmAJCFH2vMmf4WQCUfFEe8hEjnSG8QYZF2VWPDYrbF1T4EHqyHQEK7PGAItt/Ez
	 jVHNvQy94vAvzhrierNjVURJCY65l7eLXl/kVldPcVed4UKkSOkytqo4adThRBCfZPuAC
	 Ru0LT0m9Dr2P2SlZQ3oacsVLrkT7d6CoKR7GhgbsoxlqgkmCY6hbw9Z5QVfh8rSOIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=mt7ffCuy;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A65606A339
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 14:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A65606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=mt7ffCuy
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5552e47aa3so291441466b.3
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 06:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605510; x=1798210310; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pe9LJ+8TUzL9s6JzTsU7SF90ep+ZMPD8GzryztrXdNM=;
        b=mt7ffCuyGPNr0W3Agp8RVreq3EA+Op/J9m2/fKdxpM84w2MRukCEwaHGfCtUhR5MH3
         FmPbWZgCH1ZApR4kw00XI/AjG/jj8dwHdaxN+hUeCOIo1YOPHVj4foQk2wvcxbzokdPr
         L9QvKz0J4x6Ig34udQ++ld3IFOuLNKPxnCno+fsYQN2ivfYiiT52gyS105PSi4n7MzLB
         E4swe8+YlLXc9XkTdA+OYP9JvJ5fAeU/boRPCu8CTF9fGM6NJhLgej57IKLQB6S9Ur+B
         Iv/DJ7lc1WFCTSRtnWMo09MWF3ho+D0hhTX0CgjD7khXazfopSn47yXGtYynLu0XwwKe
         p2tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605510; x=1798210310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pe9LJ+8TUzL9s6JzTsU7SF90ep+ZMPD8GzryztrXdNM=;
        b=StsQxqHVsVI45HS6o14V3S/yZRlY5ng/+TcB1ehnF7sJJGtyghosMB+3mplE4VW8B1
         rMCwn0peQ9b2U6Kmc7sXvc8AyQZH7H6fvOonR2j3dT6KZn+XFE1N4/JU7Ptgu4EpOobQ
         344sU1jmZ9WySWPUi69FR4NQ8ZlJA6hofTIC1e+hp9+FtHmWNda1b0ZTTXSg61g4UYoI
         gqBSp5TnuwciPE2nFnCKX4hMAT4P1sPXst674D5riDIPVdubdwVVgetdONVldrW07NN8
         Iv07/ZW5nnWLV8zmKW59a4kqeFATPUFSPLyn1YVDL078pbuQ9eOPITYFQI3WrDlZFkpl
         Nrrw==
X-Forwarded-Encrypted: i=1; AL+hErFVefDpUYKfSRHNrwVar2zwVPw3xX1q3TTDehjMytg0Cbr1e7wCwHPTsijsTMZNMvYdGmgyup+NwODJmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFhhXb7cn41zE72mEeNqHifZGK7R8hk++vQMlQY+5p4YKmXDTg
	nk1N4dCmTbV3SMsXtWBSXMKJlXSK/WiXFSs8tOrqwycJ7hhs9ZVq2xbSNIKeHTvi+K4=
X-Gm-Gg: AZFdTZcOwD3o0YXZDjw666iDXRYTPnysy3vtNuAQlLkGgWGrOeCXAxF7958XOjx6CNN
	OznHzN54ESEYwB1H3JFGmF1F2qAsJ2kw86S77jr/25QMGssLNTcHzg95fDhYH3oimZ8Hp4tFt7T
	pT4V1bfbRsbDNWBeP7j2IGIgPZeySK30xyE0zLR4LABy5ZiLMsiQhorNQ3Uc+hKJaKw3PMdWFtQ
	jDqgFIskXPNrq/7PS3OMLDEAm5V+T+zM6tsM6SKDly/O3wHc1zYu9adqbTO3cEfKsPUIQK1wj8z
	/lHK0kjDUfj6b3UgMSAniwSDQYCvks47LXryG0KE60a0gRmrzjJrsvSSd+VRkgkEg3M3AZD/2Q3
	2zyjTDqUKe7/2iaavIz8MIY8WUpU9yvVPFkNt8HK82JkVuGGchKPHgCI/wLG7Ta2OjmcQZfhzO4
	G4yX+2cv/In+s/7Z218D2Qr7EHCMOZUKzELyiwFAIdMJhhaR0aduN2febiCcWvNd6MLIT3Q8KyU
	dO36kh6x4i3xyL+vS8WivDN5STHyMBS2ZFkl/oxNph1Y0BbOpJxf+b3b7VnxECZOo0t9C0+2MEy
	+wGYeLxtiAols5qFkQqvmYI0e2gkfyMFwEXz6hy9OgmAK5+ml58mb76sG+5OfG5YYz4uPgvdUtH
	U0ORyzuVZAo5GGwsfo9kVwgY0N4bG
X-Received: by 2002:a17:907:d301:b0:c56:9574:13f8 with SMTP id a640c23a62f3a-c56bfc787bcmr206433366b.47.1797605510447;
        Fri, 18 Dec 2026 06:51:50 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:50 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:49 +0100
Subject: [PATCH 3/8] drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG1 against
 clock driver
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
Message-Id: <20261218-10nm-phy-fixes-v1-3-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=4958;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=uHFZP7XieAZtvf5sSBO6jkFd5Ko9apK9+t2wcKwSYwE=;
 b=PjAK+TKZrIjhOJC/iZLT/j3ddu1vlNoiDt3IWBp0SSJw+rKwRLFOsUEizNkJ64qDe4TG8Mcyt
 7ieN3FZqlH/CNmPiGyHCN+qZpGCHTIxgOrwEAhkdo6GCyd4K1gdyA1x
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

PHY_CMN_CLK_CFG1 register is updated by the PHY driver and by a mux
clock from Common Clock Framework:
devm_clk_hw_register_mux_parent_hws().  There could be a path leading to
concurrent and conflicting updates between PHY driver and clock
framework, e.g. changing the mux and enabling PLL clocks.

Add dedicated spinlock to be sure all PHY_CMN_CLK_CFG1 updates are
synchronized.

While shuffling the code, define and use PHY_CMN_CLK_CFG1 bitfields to
make the code more readable and obvious.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c         | 35 ++++++++++++++--------
 .../gpu/drm/msm/registers/display/dsi_phy_10nm.xml |  4 ++-
 2 files changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index fa6e8ec90810..fee2ea345e99 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -77,6 +77,9 @@ struct dsi_pll_10nm {
 	/* protects REG_DSI_10nm_PHY_CMN_CLK_CFG0 register */
 	spinlock_t postdiv_lock;
 
+	/* protects REG_DSI_10nm_PHY_CMN_CLK_CFG1 register */
+	spinlock_t pclk_mux_lock;
+
 	struct pll_10nm_cached_state cached_state;
 
 	struct dsi_pll_10nm *slave;
@@ -325,20 +328,31 @@ static void dsi_pll_cmn_clk_cfg0_write(struct dsi_pll_10nm *pll, u32 val)
 	spin_unlock_irqrestore(&pll->postdiv_lock, flags);
 }
 
-static void dsi_pll_disable_global_clk(struct dsi_pll_10nm *pll)
+static void dsi_pll_cmn_clk_cfg1_update(struct dsi_pll_10nm *pll, u32 mask,
+					u32 val)
 {
+	unsigned long flags;
 	u32 data;
 
+	spin_lock_irqsave(&pll->pclk_mux_lock, flags);
 	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
-	writel(data & ~BIT(5), pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	data &= ~mask;
+	data |= val & mask;
+
+	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	spin_unlock_irqrestore(&pll->pclk_mux_lock, flags);
+}
+
+static void dsi_pll_disable_global_clk(struct dsi_pll_10nm *pll)
+{
+	dsi_pll_cmn_clk_cfg1_update(pll, DSI_10nm_PHY_CMN_CLK_CFG1_CLK_EN, 0);
 }
 
 static void dsi_pll_enable_global_clk(struct dsi_pll_10nm *pll)
 {
-	u32 data;
+	u32 cfg_1 = DSI_10nm_PHY_CMN_CLK_CFG1_CLK_EN;
 
-	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
-	writel(data | BIT(5), pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	dsi_pll_cmn_clk_cfg1_update(pll, cfg_1, cfg_1);
 }
 
 static int dsi_pll_10nm_vco_prepare(struct clk_hw *hw)
@@ -503,7 +517,6 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 {
 	struct dsi_pll_10nm *pll_10nm = to_pll_10nm(phy->vco_hw);
 	struct pll_10nm_cached_state *cached = &pll_10nm->cached_state;
-	void __iomem *phy_base = pll_10nm->phy->base;
 	u32 val;
 	int ret;
 
@@ -515,11 +528,7 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 	dsi_pll_cmn_clk_cfg0_write(pll_10nm,
 				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_3_0(cached->bit_clk_div) |
 				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_7_4(cached->pix_clk_div));
-
-	val = readl(phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
-	val &= ~0x3;
-	val |= cached->pll_mux;
-	writel(val, phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	dsi_pll_cmn_clk_cfg1_update(pll_10nm, 0x3, cached->pll_mux);
 
 	ret = dsi_pll_10nm_vco_set_rate(phy->vco_hw,
 			pll_10nm->vco_current_rate,
@@ -657,7 +666,8 @@ static int pll_10nm_register(struct dsi_pll_10nm *pll_10nm, struct clk_hw **prov
 				pll_out_div,
 				pll_post_out_div,
 			}), 4, 0, pll_10nm->phy->base +
-				REG_DSI_10nm_PHY_CMN_CLK_CFG1, 0, 2, 0, NULL);
+				REG_DSI_10nm_PHY_CMN_CLK_CFG1,
+				0, 2, 0, &pll_10nm->pclk_mux_lock);
 	if (IS_ERR(pclk_mux)) {
 		ret = PTR_ERR(pclk_mux);
 		goto fail;
@@ -698,6 +708,7 @@ static int dsi_pll_10nm_init(struct msm_dsi_phy *phy)
 	pll_10nm_list[phy->id] = pll_10nm;
 
 	spin_lock_init(&pll_10nm->postdiv_lock);
+	spin_lock_init(&pll_10nm->pclk_mux_lock);
 
 	pll_10nm->phy = phy;
 
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index e13c2bf07a20..82b2cc267a53 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -13,7 +13,9 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 		<bitfield name="DIV_CTRL_3_0" low="0" high="3" type="uint"/>
 		<bitfield name="DIV_CTRL_7_4" low="4" high="7" type="uint"/>
 	</reg32>
-	<reg32 offset="0x00014" name="CLK_CFG1"/>
+	<reg32 offset="0x00014" name="CLK_CFG1">
+		<bitfield name="CLK_EN" pos="5" type="boolean"/>
+	</reg32>
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>
 	<reg32 offset="0x00020" name="VREG_CTRL"/>

-- 
2.56.1

